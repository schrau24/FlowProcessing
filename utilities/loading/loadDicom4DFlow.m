function [nframes, res, fov, pixdim, timeres, v, MAG, magWeightVel, angio, vMean, VENC, ori, loadInfo] = ...
    loadDicom4DFlow(directory, varargin)
% loadDicom4DFlow  Load 4D flow DICOMs from any vendor (Philips, Siemens, GE, United Imaging),
%                  classic (one image per file) or enhanced (multi-frame)
%
%   [nframes, res, fov, pixdim, timeres, v, MAG, magWeightVel, angio, vMean, VENC, ori] = ...
%       loadDicom4DFlow(directory)
%   [..., ori, loadInfo] = loadDicom4DFlow(directory, 'Vendor', 'siemens', 'VelocitySign', [1 1 -1])
%
%   directory: parent folder of the scan. All files below it are read, with any folder structure
%   (one folder per series, everything in one folder, Mag / Phase folders, ...). Other series in
%   the folder (localizers, other scans) are left out when their geometry or image type differs.
%   When the folder holds several 4D flow scans a list is shown to choose one (or use 'Scan').
%
%   Options (name-value):
%     'Vendor'       'philips' | 'siemens' | 'ge' | 'uih'. Default: from the Manufacturer tag.
%     'VelocitySign' [sx sy sz], multiplies the three output velocity components (image axes,
%                    see below). Default [1 1 1]. To correct a sign convention without editing
%                    the code when a vendor's default turns out wrong on real data.
%     'Scan'         number of the scan to load when the folder holds several (the numbers are
%                    listed in the error message / selection list). Default: ask.
%
%   Outputs: as loadPARREC / loadMrStruct. The volumes are [rows cols slices]
%   (+ [3 frames] for v). Dim 1 runs along the column direction of the image, dim 2 along the row
%   direction and dim 3 (slices) along the slice normal cross(row, column), so the slice order
%   does not depend on how the files are stored. v(:,:,:,d,:) is the velocity along dim d (mm/s),
%   for oblique acquisitions too: the measured components are projected on the image axes.
%   loadInfo (optional): .summary, lines on what was loaded (vendor, scan, where the velocity
%   directions and the VENC came from); .warnings, the fallbacks that were used (directions
%   assumed from the series order, VENC not in the headers, no magnitude, ...).
%
%   Steps
%     1. the headers of all files, in parallel with parfor when the Parallel Computing Toolbox is
%        available; uncompressed single-frame files with fastDicomRead, the others with dicominfo
%        (enhanced: one header per frame)
%     2. magnitude / phase from ImageType (or ComplexImageComponent, the Philips frame type, GE
%        (0043,102F))
%     3. the images are grouped by geometry (size and orientation); sets of 3 velocity encoding
%        directions are the 4D flow scans (several: a list to choose from)
%     4. slices from the position along the slice normal, frames from the trigger time
%     5. the pixels, only of the images of the chosen scan
%     6. vendor section (vendorRules below): encoding direction of each phase series, VENC, and
%        how the phase pixels become velocities
%     7. velocities along the image axes: v_img = (dimVec/E)*P, with E the encoding directions
%        (patient axes) and dimVec the image axes

ip = inputParser;
ip.addParameter('Vendor', '', @(x) ischar(x) || isstring(x));
ip.addParameter('VelocitySign', [1 1 1], @(x) isnumeric(x) && numel(x) == 3);
ip.addParameter('Scan', [], @(x) isempty(x) || (isnumeric(x) && isscalar(x)));
ip.parse(varargin{:});
opts = ip.Results;

warnState = warning;
warning('off','all');
restoreWarnings = onCleanup(@() warning(warnState));    % also when an error is thrown
disp('Loading data (DICOM, any vendor)')
tStart = tic;

%% all files below the folder (any folder structure)
L = dir(fullfile(directory,'**','*'));
L = L(~[L.isdir]);
[~,~,ext] = cellfun(@fileparts, {L.name}, 'UniformOutput', false);
skipExt = {'.txt','.xml','.json','.mat','.jpg','.jpeg','.png','.csv','.pdf','.zip','.log','.m', ...
    '.md','.ini','.rec','.par','.nii','.gz','.bak','.html'};
L = L(~ismember(lower(ext), skipExt) & ~strcmpi({L.name},'DICOMDIR'));
paths = fullfile({L.folder},{L.name});
nF = numel(paths);
if nF == 0
    error('No files found in %s', directory);
end

%% headers of every file (the pixels are read later, only for the images of the scan)
Hc = cell(nF,1);
parfor k = 1:nF
    Hc{k} = readImageHeaders(paths{k});
end
H = [Hc{~cellfun(@isempty, Hc)}]';
clear Hc
if isempty(H)
    error('No magnitude or phase images found in %s (%d files)', directory, nF);
end
fprintf('  %d magnitude / phase images in %d files, headers read in %.1f s\n', numel(H), nF, toc(tStart));

%% vendor
if isempty(opts.Vendor)
    vendor = vendorName({H.manufacturer});
else
    vendor = vendorName({char(opts.Vendor)});
end
fprintf('  vendor: %s\n', vendor);
loadInfo = struct('summary', {{}}, 'warnings', {{}});

%% the 4D flow scans: per geometry (size, orientation), sets of 3 velocity encoding directions
isP  = strcmp({H.type}','P');
geo  = arrayfun(@(h) sprintf('%dx%d %s', h.rows, h.cols, mat2str(round(h.iop,3))), H, 'UniformOutput', false);
gkey = arrayfun(@(h) [h.series '|' h.dirKey], H, 'UniformOutput', false);
[cand, found] = findScans(H, isP, geo, gkey);
if isempty(cand)
    error(['No scan with 3 velocity encoding directions found. Phase images per geometry:\n  %s\n' ...
        'Phase series: %s'], strjoin(found, '\n  '), strjoin(unique({H(isP).desc}), ', '));
end
k = 1;
if numel(cand) > 1
    list = arrayfun(@(q) sprintf('%d: %s', q, cand(q).label), 1:numel(cand), 'UniformOutput', false);
    if ~isempty(opts.Scan)
        k = opts.Scan;
        if k < 1 || k > numel(cand)
            error('loadDicom4DFlow:scan', '''Scan'' must be 1 to %d:\n  %s', numel(cand), strjoin(list, '\n  '));
        end
    elseif usejava('desktop')
        [k, ok] = listdlg('Name', 'Select 4D flow scan', 'PromptString', ...
            {sprintf('%d 4D flow scans found in the folder.', numel(cand)), 'Select the scan to load:'}, ...
            'SelectionMode', 'single', 'ListString', {cand.label}, 'ListSize', [640 160]);
        if ~ok
            error('loadDicom4DFlow:cancelled', 'No scan selected');
        end
    else
        error('loadDicom4DFlow:severalScans', '%d 4D flow scans found, choose one with ''Scan'', k:\n  %s', ...
            numel(cand), strjoin(list, '\n  '));
    end
    fprintf('  %d 4D flow scans found, loading %s\n', numel(cand), list{k});
    loadInfo.summary{end+1} = sprintf('%d scans in the folder, loaded: %s', numel(cand), cand(k).label);
end
sel  = strcmp(geo, cand(k).geo) & (~isP | ismember(gkey, cand(k).keys));
if nnz(~sel) > 0
    fprintf('  %d images of other series left out\n', nnz(~sel));
end
H    = H(sel);  gkey = gkey(sel);  isP = isP(sel);

%% geometry: slice positions along the slice normal
iP1    = find(isP, 1);
iop    = H(iP1).iop(:)';
rowVec = iop(1:3);                      % direction of increasing column index
colVec = iop(4:6);                      % direction of increasing row index
nrm    = cross(rowVec, colVec);         % slice normal
pos    = vertcat(H.ipp) * nrm(:);       % position of every image along the normal (mm)
slPos  = uniquetol(pos(isP), 0.05, 'DataScale', 1);     % ascending: slice index increases along +normal
[onGrid, sIdx] = ismembertol(pos, slPos, 0.05, 'DataScale', 1);
nslices = numel(slPos);
rows = double(H(iP1).rows);  cols = double(H(iP1).cols);
ps   = H(iP1).ps;                       % [row spacing, column spacing]
if nslices > 1
    dz = mean(diff(slPos));
elseif ~isnan(H(iP1).thick)
    dz = H(iP1).thick;
else
    dz = 1;
end
pixdim = [ps(1) ps(2) dz];
res    = [rows cols nslices];
fov    = pixdim.*res/10;

%% phase series: one per velocity encoding direction
iP = find(isP & onGrid);
[ukey, ~, gIdx] = unique(gkey(iP), 'stable');
% order the groups by series number, then by key, so the order does not depend on the file order
sn = arrayfun(@(g) min([H(iP(gIdx == g)).seriesNumber]), 1:3);
[~, ord] = sortrows([sn(:) (1:3)']);
[~, rnk] = sort(ord);  gIdx = rnk(gIdx);  ukey = ukey(ord);
gIdx = gIdx(:);

% frame of every image: rank of its trigger time among the images of the same slice and series
fIdx = zeros(numel(H),1);
nfG  = zeros(1,3);
for g = 1:3
    ig = iP(gIdx == g);
    [fIdx(ig), nfG(g)] = frameRank([H(ig).trig]', sIdx(ig), nslices, ukey{g});
end
if any(nfG ~= nfG(1))
    error('The phase series have different numbers of frames: %s', mat2str(nfG));
end
nframes = nfG(1);
ig1 = iP(gIdx == 1);
tt  = accumarray(fIdx(ig1), [H(ig1).trig]', [nframes 1], @mean);
timeres = mean(diff(tt));
if nframes == 1 || isnan(timeres), timeres = 0; end
fprintf('  %d x %d x %d slices, %d frames, resolution %.2f x %.2f x %.2f mm, %.1f ms per frame\n', ...
    rows, cols, nslices, nframes, pixdim, timeres);
loadInfo.summary{end+1} = sprintf('%s, %s: %d x %d x %d, %d frames', vendor, H(iP1).desc, rows, cols, nslices, nframes);

%% magnitude: a series with an image for every slice and frame, preferably of the same series as
% the phase images, else the nearest series number
iM  = find(strcmp({H.type}','M') & onGrid);
igM = [];
if ~isempty(iM)
    [uk, ~, mg] = unique(gkey(iM), 'stable');
    phaseSeries = unique({H(iP).series});
    snP  = min([H(iP).seriesNumber]);
    pref = zeros(numel(uk), 2);
    for q = 1:numel(uk)
        ig = iM(mg == q);
        pref(q,:) = [~any(ismember({H(ig).series}, phaseSeries)), abs(min([H(ig).seriesNumber]) - snP)];
    end
    [~, ordM] = sortrows([pref (1:numel(uk))']);
    for q = ordM(:)'
        ig = iM(mg == q);
        try
            [fm, nfm] = frameRank([H(ig).trig]', sIdx(ig), nslices, uk{q});
        catch
            continue
        end
        if nfm ~= nframes, continue, end
        fIdx(ig) = fm;  igM = ig;
        if numel(uk) > 1
            fprintf('  %d magnitude series found, using %s (series %d)\n', numel(uk), H(ig(1)).desc, H(ig(1)).seriesNumber);
        end
        break
    end
end

%% pixels: only the images of the scan
tPix = tic;
need = [iP; igM(:)];
Px = cell(numel(H), 1);
Px(need) = readPixels(H(need));
fprintf('  pixels of %d images read in %.1f s\n', numel(need), toc(tPix));

%% vendor section: encoding directions, VENC, velocity scaling
E = nan(3,3);  vencG = nan(1,3);  srcG = cell(1,3);  vsrcG = cell(1,3);  descG = cell(1,3);
for g = 1:3
    h1 = H(iP(find(gIdx == g, 1)));
    [e, vencG(g), srcG{g}, vsrcG{g}] = vendorRules(h1, vendor, rowVec, colVec, nrm);
    if ~isempty(e), E(g,:) = e(:)'/norm(e); end
    descG{g} = h1.desc;
end
% Philips: the flow is encoded along the image axes (readout, phase, slice); the PC velocity
% (2001,101A), or the standard VelocityEncodingDirection, only names the patient axis (RL, AP, FH)
% closest to each. Checked for (2001,101A) against the PAR/REC of the same oblique scan: every
% phase series equals one PAR component (correlation +-1).
isPh = strcmp(vendor, 'philips') & ismember(srcG, {'Philips (2001,101A)', 'VelocityEncodingDirection'});
if all(isPh)
    E = philipsImageAxes(E, [colVec; rowVec; nrm]);
    srcG = cellfun(@(s, w) sprintf('%s, image axis %d', s, w), srcG, ...
        num2cell(philipsAxisIndex(E, [colVec; rowVec; nrm])), 'UniformOutput', false);
elseif any(isPh)
    loadInfo = addWarning(loadInfo, ['Only some phase series have a Philips velocity encoding direction: ' ...
        'those are taken as patient axes. Check the velocity directions.']);
end
if any(isnan(E(:)))
    loadInfo = addWarning(loadInfo, ['The velocity encoding directions are not in the headers: the order ' ...
        'RL, AP, FH of the series is assumed. Check the velocity directions.']);
    E = eye(3);  srcG(:) = {'series order'};
end
if rcond(E) < 1e-3
    error('The three velocity encoding directions are not independent: %s', mat2str(E,2));
end
for g = 1:3
    fprintf('  phase series %d (%s): encoding direction %s (%s), VENC %g cm/s (%s)\n', ...
        g, descG{g}, mat2str(round(E(g,:),2)), srcG{g}, vencG(g), vsrcG{g});
end
dirSrc = unique(regexprep(srcG, ', image axis \d', ''));
loadInfo.summary{end+1} = sprintf('velocity directions from: %s', strjoin(dirSrc, ', '));

Pv = cell(1,3);  how = cell(1,3);
for g = 1:3
    ig = iP(gIdx == g);
    Pr = assembleVolume(Px(ig), H(ig), sIdx(ig), fIdx(ig), rows, cols, nslices, nframes, true);
    [Pv{g}, how{g}] = phaseToVelocity(Pr, H(ig(1)), vencG(g), vendor);
end
fprintf('  phase to velocity: %s\n', how{1});
if any(contains(how, 'largest value'))
    loadInfo = addWarning(loadInfo, ['The phase images have no rescale intercept: the largest phase value is ' ...
        'taken as the VENC. Check the velocity values.']);
end
VENC = max(vencG)*10;                   % mm/s
if isnan(VENC)
    VENC = max(cellfun(@(x) double(max(abs(x(:)))), Pv));
    fprintf('  VENC not in the headers: set to the largest velocity, %.0f mm/s\n', VENC);
    loadInfo = addWarning(loadInfo, sprintf(['The VENC is not in the headers: set to the largest velocity, ' ...
        '%.0f cm/s. Check the VENC.'], VENC/10));
    loadInfo.summary{end+1} = sprintf('VENC %.0f cm/s (largest velocity, not in the headers)', VENC/10);
else
    vs = unique(vsrcG(~cellfun(@isempty, vsrcG)));
    loadInfo.summary{end+1} = sprintf('VENC %g cm/s from: %s; %s', max(vencG), strjoin(vs, ', '), how{1});
end

%% velocities along the image axes
% P = E*Vpatient for the measured P (E: encoding directions, patient axes x = L, y = P, z = H).
% Volume dim 1 runs along colVec, dim 2 along rowVec and dim 3 along the normal, so the velocity
% along the image axes is Vimage = dimVec*Vpatient = (dimVec/E)*P, oblique acquisitions included.
dimVec = [colVec; rowVec; nrm];
M3 = dimVec / E;
M3(abs(M3) < 1e-6) = 0;
M3 = diag(opts.VelocitySign(:)) * M3;
fprintf('  velocity along the image axes (dim 1, 2, 3) = M * (phase series 1, 2, 3), M =\n');
fprintf('    [%+.2f %+.2f %+.2f]\n', M3');
v = zeros(rows, cols, nslices, 3, nframes);
for d = 1:3
    tmp = zeros(rows, cols, nslices, nframes, 'single');
    for g = 1:3
        if M3(d,g) ~= 0
            tmp = tmp + single(M3(d,g))*Pv{g};
        end
    end
    v(:,:,:,d,:) = permute(double(tmp), [1 2 3 5 4]);
end
clear Pv tmp Pr

%% magnitude
if isempty(igM)
    loadInfo = addWarning(loadInfo, 'No complete magnitude series found: the magnitude is set to 1.');
    MAG = ones(rows, cols, nslices, nframes);
else
    MAG = double(assembleVolume(Px(igM), H(igM), sIdx(igM), fIdx(igM), rows, cols, nslices, nframes, false));
end
clear Px

%% orientation labels
[~, ax] = max(abs(nrm));
labs = {'sagittal','coronal','axial'};      % dominant direction of the slice normal: RL, AP, FH
ori.label = labs{ax};
ori = dicomOrientToLabels(iop, ori);
fprintf('  slice orientation %s (normal %s), axes %s / %s / %s\n', ori.label, mat2str(round(nrm,2)), ...
    ori.vxlabel, ori.vylabel, ori.vzlabel);
loadInfo.summary{end+1} = sprintf('%s slices, axes %s / %s / %s', ori.label, ori.vxlabel, ori.vylabel, ori.vzlabel);

%%
vMean = mean(v,5);
MAG = MAG./max(MAG(:));

[magWeightVel, angio] = calc_angio(MAG, v, VENC);

for q = 1:numel(loadInfo.warnings)
    fprintf(2, '  Warning: %s\n', loadInfo.warnings{q});
end
fprintf('Load Data finished (%.1f s)\n', toc(tStart));
end

% =========================================================================
% The 4D flow scans in the folder
% =========================================================================
% Per geometry (matrix size and orientation) the phase series / directions (gkey) are sorted by
% series number and taken 3 by 3: one scan is 3 series with 3 different encoding directions (or
% exactly 3 series when the directions are not in the headers). A repeated scan with the same
% geometry is a second set of 3.
function [cand, found] = findScans(H, isP, geo, gkey)
cand  = struct('geo', {}, 'keys', {}, 'label', {});
found = {};
[ugeo, ~, gi] = unique(geo);
for c = 1:numel(ugeo)
    iPc = find(gi == c & isP);
    if isempty(iPc), continue, end
    [uk, ~, kk] = unique(gkey(iPc));
    nG = numel(uk);
    found{end+1} = sprintf('%s: %d phase series/directions (%d images)', ugeo{c}, nG, numel(iPc)); %#ok<AGROW>
    if mod(nG, 3) ~= 0, continue, end
    sn = accumarray(kk(:), [H(iPc).seriesNumber]', [nG 1], @min);
    dk = arrayfun(@(q) H(iPc(find(kk == q, 1))).dirKey, 1:nG, 'UniformOutput', false);
    [~, o] = sortrows([sn (1:nG)']);
    for t = 1:3:nG
        q = o(t:t+2);
        if nG > 3 && numel(unique(dk(q))) ~= 3, continue, end
        idx = iPc(ismember(kk, q));
        h1  = H(idx(1));
        n   = cross(h1.iop(1:3), h1.iop(4:6));
        ns  = numel(uniquetol(vertcat(H(idx).ipp)*n(:), 0.05, 'DataScale', 1));
        [~, a] = max(abs(n));
        orient = {'sagittal','coronal','axial'};
        serNums = strjoin(arrayfun(@num2str, unique(sn(q))', 'UniformOutput', false), ', ');
        lab = sprintf('%s (series %s): %d x %d x %d, %d frames, %s', h1.desc, serNums, ...
            h1.rows, h1.cols, ns, round(numel(idx)/(3*ns)), orient{a});
        cand(end+1) = struct('geo', ugeo{c}, 'keys', {uk(q)}, 'label', lab); %#ok<AGROW>
    end
end
end

function info = addWarning(info, msg)
info.warnings{end+1} = msg;
end

% =========================================================================
% Vendor section
% =========================================================================
% Encoding direction (patient axes x = L, y = P, z = H; a positive phase is flow along e) and VENC
% (cm/s) of one phase series, from its first image.
%
%   1. DICOM VelocityEncodingDirection (0018,9090), any vendor (United Imaging, enhanced DICOM)
%   2. Philips PC velocity (2001,101A): names the patient axis closest to the encoded image axis;
%      mapped to that image axis (column, row or slice normal), positive towards L, P, H
%      (philipsImageAxes, applied to the three series together)
%   3. Siemens / GE strings 'v150_through', 'v150_rl', ... (0051,1014), (0021,1129) or the
%      sequence name ('..._v150in'). The in-plane directions are the image axes ('rl' is the image
%      axis closest to RL), positive towards L, P, H. Through-plane:
%        Siemens: towards H for an axial slice, A for a coronal slice and L for a sagittal slice
%        GE:      along the slice normal cross(row, column)
%      (the conventions of the former loadSiemensDicom and loadGEDicom, in git history up to 4c5367a)
%   4. 'RL', 'AP', 'FH' in the series description / protocol name (patient axes)
%   VENC: VelocityEncodingMaximumValue (0018,9217), the Siemens / GE string, and for Philips the
%   PC velocity or the rescale intercept (-VENC). vencSrc: where it came from.
%   (Philips: the directions are moved to the image axes afterwards, see philipsImageAxes)
function [e, venc, src, vencSrc] = vendorRules(h, vendor, rowVec, colVec, nrm)
e = [];  src = '';  venc = h.venc;  vencSrc = h.vencSrc;
if ~isempty(h.vec) && any(h.vec)
    e = h.vec;  src = h.vecSrc;
elseif ~isempty(h.sdir)
    ax = find(strcmp(h.sdir, {'rl','ap','fh'}));
    src = sprintf('%s ''%s''', h.sdirSrc, h.sdir);
    if strcmp(h.sdir, 'through')
        e = nrm;
        if strcmp(vendor, 'siemens')
            target = [1 0 0; 0 -1 0; 0 0 1];        % sagittal: L, coronal: A, axial: H
            [~, a] = max(abs(nrm));
            e = nrm*sign(dot(nrm, target(a,:)));
        end
    elseif strcmp(h.sdirFrame, 'image')
        cand = [rowVec; colVec];
        [~, w] = max(abs(cand(:,ax)));
        e = cand(w,:)*sign(cand(w,ax));
    else
        e = zeros(1,3);  e(ax) = 1;
    end
end
if isnan(venc) && strcmp(vendor, 'philips')
    % PC velocity first: on scanner exports it equals -intercept, but offline reconstructions store
    % the phase (e.g. intercept -3142 for +-pi in mrad) and keep the VENC only in (2001,101A)
    if strcmp(h.vecSrc, 'Philips (2001,101A)')
        venc = max(abs(h.vec));  vencSrc = 'Philips PC velocity (2001,101A)';
    elseif h.intercept ~= 0
        venc = abs(h.intercept);  vencSrc = 'rescale intercept';
    end
end
end

% Philips: encoding directions on the image axes. tagE: the tagged direction of the 3 phase series
% (PC velocity or VelocityEncodingDirection; patient axes, rows), imAx: the image axes
% [column; row; normal] (rows, patient axes). Each series gets the image axis closest to its
% tagged patient axis, jointly so that each axis is used once, signed towards the positive patient
% axis (L, P, H), or the negative one when the tag is negative.
function E = philipsImageAxes(tagE, imAx)
[~, tagAx] = max(abs(tagE), [], 2);                 % tagged patient axis of each series
P = perms(1:3);
score = zeros(size(P,1), 1);
for q = 1:size(P,1)
    for g = 1:3
        score(q) = score(q) + abs(imAx(P(q,g), tagAx(g)));
    end
end
[~, b] = max(score);
E = zeros(3);
for g = 1:3
    w = P(b,g);
    E(g,:) = imAx(w,:)*sign(imAx(w, tagAx(g)))*sign(tagE(g, tagAx(g)));
end
end

function w = philipsAxisIndex(E, imAx)
[~, w] = max(abs(E*imAx'), [], 2);
w = w(:)';
end

% Velocity (mm/s) from the rescaled phase image
%   Philips, United Imaging: the rescaled value is the velocity in cm/s (rescale intercept -VENC),
%     or a phase when the intercept is not -VENC (offline reconstructions: -3142 for -pi in mrad)
%   Siemens, GE: the rescaled value is a phase, -range .. range for -VENC .. VENC, with
%     range = |rescale intercept| (Siemens: 0 .. 4095, slope 2, intercept -4096), or the largest
%     value when the intercept is 0 (as the former loadSiemensDicom / loadGEDicom)
%   other: velocity in cm/s if the values stay within the VENC, else a phase
function [P, how] = phaseToVelocity(P, h, venc, vendor)
switch vendor
    case {'philips','uih'}
        mode = 'velocity';
        % rescaled range different from the VENC: the pixels are a phase (offline reconstructions,
        % e.g. Philips with intercept -3142 = -pi in mrad and the VENC in (2001,101A))
        if ~isnan(venc) && h.intercept ~= 0 && abs(abs(h.intercept) - venc) > 0.01*venc
            mode = 'phase';
        end
    case {'siemens','ge'}
        mode = 'phase';
    otherwise
        if ~isnan(venc) && max(abs(P(:))) > 1.05*venc
            mode = 'phase';
        else
            mode = 'velocity';
        end
end
if strcmp(mode, 'velocity')
    P = P*10;
    how = 'rescaled pixel values are velocities in cm/s';
    return
end
if isnan(venc)
    error('VENC not found in the headers, needed to scale the phase images');
end
range = abs(h.intercept);
if range > 0
    how = sprintf('phase, VENC at %g (rescale intercept)', range);
else
    range = double(max(abs(P(:))));
    how = sprintf('phase, VENC at the largest value %g', range);
end
P = P*single(venc*10/range);
end

function vendor = vendorName(manufacturers)
m = lower(strtrim(manufacturers(:)));
m = m(~cellfun(@isempty, m));
vendor = 'unknown';
if isempty(m), return, end
[um, ~, im] = unique(m);
s = um{mode(im)};
if contains(s, 'philips')
    vendor = 'philips';
elseif contains(s, 'siemens')
    vendor = 'siemens';
elseif startsWith(s, 'ge') || contains(s, 'general electric')
    vendor = 'ge';
elseif contains(s, 'uih') || contains(s, 'united imaging')
    vendor = 'uih';
end
end

% =========================================================================
% Reading
% =========================================================================
% Headers of the magnitude / phase images of one file (struct array, one per image; enhanced: one
% per frame). The pixels are read later (readPixels), only for the images of the chosen scan.
function Hs = readImageHeaders(file)
Hs = [];
try
    info = fastDicomRead(file, false);
catch
    info = [];
end
if ~isempty(info)                           % uncompressed single frame
    h = imageHeader(info);
    if ~isempty(h.type)
        h.file = file;  Hs = h;
    end
    return
end
try
    info = dicominfo(file);
catch
    return                                  % not DICOM
end
try
    if isfield(info,'PerFrameFunctionalGroupsSequence') && isfield(info,'NumberOfFrames') ...
            && info.NumberOfFrames > 1
        Hs = enhancedFrames(info);
        for q = 1:numel(Hs), Hs(q).file = file; end
    else
        h = imageHeader(info);
        if ~isempty(h.type)
            h.file = file;  Hs = h;
        end
    end
catch
    Hs = [];
end
end

% Pixels of the images Hs (cell array, same order), each file read once, in parallel
function Px = readPixels(Hs)
[uf, ~, fi] = unique({Hs.file});
fr = cell(numel(uf), 1);
for q = 1:numel(uf), fr{q} = [Hs(fi == q).frame]; end
Pc = cell(numel(uf), 1);
parfor q = 1:numel(uf)
    Pc{q} = readFilePixels(uf{q}, fr{q});
end
Px = cell(numel(Hs), 1);
for q = 1:numel(uf)
    Px(fi == q) = Pc{q};
end
end

% frames: 0 for a single-frame file, else the frame numbers of an enhanced file
function P = readFilePixels(file, frames)
if all(frames == 0)
    img = [];
    try
        [info, img] = fastDicomRead(file, true);
        if isempty(info), img = []; end
    catch
    end
    if isempty(img), img = dicomread(file); end
    P = repmat({img}, numel(frames), 1);
else
    X = dicomread(file);                    % rows x cols x samples x frames
    P = arrayfun(@(f) X(:,:,1,f), frames(:), 'UniformOutput', false);
end
end

% Enhanced (multi-frame) DICOM: one header per frame from the per-frame and shared functional groups
function Hs = enhancedFrames(info)
nFr = double(info.NumberOfFrames);
PF  = info.PerFrameFunctionalGroupsSequence;
SH  = struct();
if isfield(info,'SharedFunctionalGroupsSequence') && isfield(info.SharedFunctionalGroupsSequence,'Item_1')
    SH = info.SharedFunctionalGroupsSequence.Item_1;
end
Hs = repmat(emptyHeader(), 1, 0);
for f = 1:nFr
    fr = PF.(sprintf('Item_%d', f));
    s = info;
    s = setIf(s, 'ImagePositionPatient',    fgField(fr, SH, 'PlanePositionSequence',    'ImagePositionPatient'));
    s = setIf(s, 'ImageOrientationPatient', fgField(fr, SH, 'PlaneOrientationSequence', 'ImageOrientationPatient'));
    s = setIf(s, 'TriggerTime',  fgField(fr, SH, 'CardiacSynchronizationSequence', 'NominalCardiacTriggerDelayTime'));
    s = setIf(s, 'RescaleSlope',     fgField(fr, SH, 'PixelValueTransformationSequence', 'RescaleSlope'));
    s = setIf(s, 'RescaleIntercept', fgField(fr, SH, 'PixelValueTransformationSequence', 'RescaleIntercept'));
    s = setIf(s, 'PixelSpacing',   fgField(fr, SH, 'PixelMeasuresSequence', 'PixelSpacing'));
    s = setIf(s, 'SliceThickness', fgField(fr, SH, 'PixelMeasuresSequence', 'SliceThickness'));
    s = setIf(s, 'ImageType',             fgField(fr, SH, 'MRImageFrameTypeSequence', 'FrameType'));
    s = setIf(s, 'ComplexImageComponent', fgField(fr, SH, 'MRImageFrameTypeSequence', 'ComplexImageComponent'));
    s = setIf(s, 'VelocityEncodingDirection',    fgField(fr, SH, 'MRVelocityEncodingSequence', 'VelocityEncodingDirection'));
    s = setIf(s, 'VelocityEncodingMaximumValue', fgField(fr, SH, 'MRVelocityEncodingSequence', 'VelocityEncodingMaximumValue'));
    % Philips private per-frame group: image type (2005,1011) M / P, PC velocity (2001,101A)
    phType = fgField(fr, SH, 'Private_2005_140f', 'Private_2005_1011');
    s = setIf(s, 'Private_2001_101a', fgField(fr, SH, 'Private_2005_140f', 'Private_2001_101a'));
    phType = strtrim(toChar(phType));
    if any(strcmp(phType, {'M','P'}))       % the Philips frame type takes precedence
        s.ImageType = ['ORIGINAL\PRIMARY\X\' phType];
    end
    h = imageHeader(s);
    if isempty(h.type), continue, end
    h.frame = f;
    Hs(end+1) = h;                          %#ok<AGROW>
end
end

function x = fgField(fr, sh, seqName, field)
x = [];
src = {fr, sh};
for q = 1:2
    s = src{q};
    if isfield(s, seqName) && isstruct(s.(seqName)) && isfield(s.(seqName), 'Item_1') ...
            && isfield(s.(seqName).Item_1, field)
        x = s.(seqName).Item_1.(field);
        return
    end
end
end

function s = setIf(s, name, x)
if ~isempty(x), s.(name) = x; end
end

% -------------------------------------------------------------------------
% The header fields that are used, from a dicominfo or fastDicomRead struct
% -------------------------------------------------------------------------
function h = emptyHeader()
h = struct('type','', 'series','', 'seriesNumber',0, 'desc','', 'manufacturer','', ...
    'trig',NaN, 'ipp',[NaN NaN NaN], 'iop',nan(1,6), 'slope',1, 'intercept',0, ...
    'rows',0, 'cols',0, 'ps',[1 1], 'thick',NaN, ...
    'vec',[], 'vecSrc','', 'sdir','', 'sdirFrame','', 'sdirSrc','', 'venc',NaN, 'vencSrc','', ...
    'dirKey','', 'file','', 'frame',0);
end

function h = imageHeader(info)
h = emptyHeader();
cic = '';  if isfield(info,'ComplexImageComponent'), cic = info.ComplexImageComponent; end
ge  = [];  if isfield(info,'Private_0043_102f'), ge = info.Private_0043_102f; end
it  = '';  if isfield(info,'ImageType'), it = info.ImageType; end
t = imageKind(it, cic, ge);
if isempty(t), return, end
if ~isfield(info,'ImagePositionPatient') || ~isfield(info,'ImageOrientationPatient') || ...
        ~isfield(info,'Rows') || ~isfield(info,'Columns') || ~isfield(info,'PixelSpacing')
    return                                  % no geometry: not an image of the scan
end
h.type = t;
if isfield(info,'SeriesInstanceUID'), h.series = char(info.SeriesInstanceUID); end
if isfield(info,'SeriesNumber') && ~isempty(info.SeriesNumber), h.seriesNumber = double(info.SeriesNumber(1)); end
if isfield(info,'SeriesDescription'), h.desc = toChar(info.SeriesDescription); end
if isempty(h.desc) && isfield(info,'ProtocolName'), h.desc = toChar(info.ProtocolName); end
if isempty(h.desc), h.desc = sprintf('series %d', h.seriesNumber); end
if isfield(info,'Manufacturer'), h.manufacturer = toChar(info.Manufacturer); end
if isfield(info,'TriggerTime') && ~isempty(info.TriggerTime), h.trig = double(info.TriggerTime(1)); end
h.ipp = double(info.ImagePositionPatient(:))';
h.iop = double(info.ImageOrientationPatient(:))';
if isfield(info,'RescaleSlope') && ~isempty(info.RescaleSlope),         h.slope     = double(info.RescaleSlope(1)); end
if isfield(info,'RescaleIntercept') && ~isempty(info.RescaleIntercept), h.intercept = double(info.RescaleIntercept(1)); end
if isfield(info,'SliceThickness') && ~isempty(info.SliceThickness),     h.thick     = double(info.SliceThickness(1)); end
h.rows = double(info.Rows);  h.cols = double(info.Columns);
h.ps   = double(info.PixelSpacing(:))';
if isnan(h.trig), h.trig = 0; end           % no trigger time: a single frame
h = velocityInfo(h, info);
if ~isempty(h.vec)
    h.dirKey = mat2str(round(h.vec/max(abs(h.vec)), 3));
elseif ~isempty(h.sdir)
    h.dirKey = h.sdir;
end
end

% magnitude ('M') / phase ('P')
function t = imageKind(it, cic, ge)
t = '';
if iscell(it)
    parts = cellfun(@char, it(:)', 'UniformOutput', false);
else
    parts = regexp(char(it), '\\', 'split');        % values are separated by a backslash
end
parts = upper(strtrim(parts));
if numel(parts) >= 4 && any(strcmp(parts{4}, {'M','P'}))      % Philips, United Imaging
    t = parts{4};
elseif any(ismember(parts, {'P','PHASE','VELOCITY','VELOCITY MAP','PHASE MAP'}))    % Siemens, ...
    t = 'P';
elseif any(ismember(parts, {'M','MAGNITUDE','MAG'}))
    t = 'M';
end
if isempty(t) && ~isempty(cic)              % enhanced DICOM
    c = upper(toChar(cic));
    if contains(c, 'PHASE'), t = 'P'; elseif contains(c, 'MAGNITUDE'), t = 'M'; end
end
if isempty(t) && ~isempty(ge)               % GE (0043,102F): 0 magnitude, 1 phase
    if isa(ge, 'uint8') && numel(ge) >= 2, ge = typecast(ge(1:2), 'int16'); end
    if ge(1) == 0, t = 'M'; elseif ge(1) == 1, t = 'P'; end
end
end

% velocity encoding direction and VENC from the header of one image (see vendorRules)
function h = velocityInfo(h, info)
% DICOM standard (patient axes)
if isfield(info,'VelocityEncodingDirection') && numel(info.VelocityEncodingDirection) == 3 ...
        && any(info.VelocityEncodingDirection)
    h.vec = double(info.VelocityEncodingDirection(:))';
    h.vecSrc = 'VelocityEncodingDirection';
end
if isfield(info,'VelocityEncodingMaximumValue') && ~isempty(info.VelocityEncodingMaximumValue) ...
        && info.VelocityEncodingMaximumValue(1) > 0
    h.venc = double(info.VelocityEncodingMaximumValue(1));
    h.vencSrc = 'VelocityEncodingMaximumValue';
end
% Philips PC velocity (2001,101A)
if isempty(h.vec) && isfield(info,'Private_2001_101a')
    x = info.Private_2001_101a;
    vec = [];
    if isnumeric(x) && numel(x) == 3 && ~isa(x,'uint8')
        vec = double(x(:))';
    elseif isnumeric(x) && numel(x) == 12     % three 4-byte floats, little endian
        vec = double(typecast(uint8(x(:)'), 'single'));
    end
    if ~isempty(vec) && any(vec)
        h.vec = vec;  h.vecSrc = 'Philips (2001,101A)';
    end
end
% Siemens / GE strings: 'v150_through', 'v150_rl', sequence name '..._v150in'
srcs = {'Private_0051_1014','(0051,1014)'; 'Private_0021_1129','(0021,1129)'; 'SequenceName','sequence name'};
for q = 1:size(srcs,1)
    if ~isfield(info, srcs{q,1}), continue, end
    tok = regexp(toChar(info.(srcs{q,1})), 'v(\d+)_?(through|rl|ap|fh|in)(?![a-z])', 'tokens', 'once', 'ignorecase');
    if isempty(tok), continue, end
    d = lower(tok{2});  if strcmp(d, 'in'), d = 'through'; end
    h.sdir = d;  h.sdirFrame = 'image';  h.sdirSrc = srcs{q,2};
    if isnan(h.venc), h.venc = str2double(tok{1});  h.vencSrc = srcs{q,2}; end
    break
end
% 'RL', 'AP', 'FH' in the series description / protocol name (patient axes)
if isempty(h.vec) && isempty(h.sdir) && strcmp(h.type, 'P')
    txt = h.desc;
    if isfield(info,'ProtocolName'), txt = [txt ' ' toChar(info.ProtocolName)]; end
    tok = regexp(upper(txt), '(?<![A-Z])(RL|LR|AP|PA|FH|HF)(?![A-Z])', 'tokens');
    if ~isempty(tok)
        tok = [tok{:}];
        axn = unique(cellfun(@(s) find(contains({'RLLR','APPA','FHHF'}, s), 1), tok));
        if isscalar(axn)
            labs = {'rl','ap','fh'};
            h.sdir = labs{axn};  h.sdirFrame = 'patient';  h.sdirSrc = 'series description';
        end
    end
end
end

function s = toChar(x)
if isempty(x)
    s = '';
elseif iscell(x)
    s = strjoin(cellfun(@toChar, x(:)', 'UniformOutput', false), '\');
elseif isnumeric(x)
    s = char(uint8(x(:)'));
else
    s = char(x);
end
s = strtrim(s(s ~= 0));
end

% -------------------------------------------------------------------------
% Frame of every image of one series: rank of its trigger time among the images of its slice
% -------------------------------------------------------------------------
function [fIdx, nf] = frameRank(trig, sIdx, ns, name)
fIdx = zeros(size(trig));
cnt = accumarray(sIdx(:), 1, [ns 1]);
if any(cnt == 0)
    error('Series %s: no images for %d of the %d slices', name, nnz(cnt == 0), ns);
end
if any(cnt ~= cnt(1))
    error('Series %s: the number of images per slice varies (%d to %d)', name, min(cnt), max(cnt));
end
nf = cnt(1);
for s = 1:ns
    ii = find(sIdx == s);
    [~, o] = sort(trig(ii));
    fIdx(ii(o)) = 1:numel(ii);
end
end

% -------------------------------------------------------------------------
% Volume [rows cols slices frames] (single) from the images of one series
% -------------------------------------------------------------------------
function vol = assembleVolume(Pimgs, Hs, sIdx, fIdx, rows, cols, ns, nf, rescale)
vol = zeros(rows, cols, ns, nf, 'single');
filled = false(ns, nf);
for k = 1:numel(Pimgs)
    if filled(sIdx(k), fIdx(k))
        error('Two images for slice %d, frame %d in the same series', sIdx(k), fIdx(k));
    end
    img = single(Pimgs{k});
    if ~isequal(size(img), [rows cols])
        error('Image size differs between the files');
    end
    if rescale
        img = img*single(Hs(k).slope) + single(Hs(k).intercept);
    end
    vol(:,:,sIdx(k),fIdx(k)) = img;
    filled(sIdx(k), fIdx(k)) = true;
end
if ~all(filled(:))
    error('%d of the %d images (slices x frames) are missing in a series', nnz(~filled), numel(filled));
end
end
