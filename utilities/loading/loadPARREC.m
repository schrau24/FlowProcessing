function [nframes, res, fov, pixdim, timeres, v, MAG, magWeightVel, angio, vMean, VENC, ori] = ...
    loadPARREC(directory, filename)
% Get and load input directory

fBase = filename(1:end-5);

warning('off','all');
% find all reconstructions in the same folder
files = dir([directory, fBase, '*.par']);
% quickly load in headers to parse data type
keepPar = zeros(size(files));
delayedReconFlag = 0;
for ii = 1:length(files)
    [~,h] = readrec_V4_2(fullfile(files(ii).folder,files(ii).name),0,'quiet','par');
    if unique(h.tbl(:,5)) == 0  % we only have type = MAG
        if sum(unique(h.tbl(:,6)) == [2;4]) == 2    % we have magnitude and pcmra, this is a delayed recon
            delayedReconFlag = 1; keepPar(ii) = 2;
        end
    else
        keepPar(ii) = 1;
    end
end

%% grab each parrec and save corresponding data
disp('Loading data')
if delayedReconFlag
    hv = cell(1,3);     % header of the velocity file encoding RL, AP, FH (order of the header triplet)
    for ii = 1:length(files)
        if keepPar(ii) > 0
            if keepPar(ii) == 2
                PARRECFILE = fullfile(directory,files(ii).name);
                [IMG,h1] = readrec_V4_2(PARRECFILE, delayedReconFlag);
                MAG = double(squeeze(IMG(:,:,:,:,:,1,:))); clear IMG;
            else
                PARRECFILE = fullfile(directory,files(ii).name);
                [IMG,h3] = readrec_V4_2(PARRECFILE, delayedReconFlag);
                if size(IMG,6) == 2
                    IMG = IMG(:,:,:,1,1,2,:);
                end
                [~,I] = max(h3.pevelocity);
                switch I
                    case 1  % velocity in mm/s, 1st entry of the header triplet (RL)
                        vx = squeeze(double(IMG))*10;
                    case 2  % 2nd entry (AP)
                        vy = squeeze(double(IMG))*10;
                    case 3  % 3rd entry (FH), velocity, in mm/s
                        vz = squeeze(double(IMG))*10;
                end
                hv{I} = h3;
            end
        end
    end
else
    PARRECFILE = fullfile(directory,[fBase, '1.rec']);
    [IMG,h1] = readrec_V4_2(PARRECFILE, 0);
    IMG = single(IMG);
    % this is the readout direction
    vx = squeeze(IMG(:,:,:,:,:,2,:));
    mag1 = squeeze(IMG(:,:,:,:,:,1,:)); clear IMG;

    PARRECFILE = fullfile(directory,[fBase, '2.rec']);
    [IMG,h2] = readrec_V4_2(PARRECFILE, 0);
    IMG = single(IMG);
    % this is the phase direction
    vy = squeeze(IMG(:,:,:,:,:,2,:));
    mag2 = squeeze(IMG(:,:,:,:,:,1,:)); clear IMG;

    PARRECFILE = fullfile(directory,[fBase, '3.rec']);
    [IMG,h3] = readrec_V4_2(PARRECFILE, 0 );
    IMG = single(IMG);
    % this is the slice direction
    vz = squeeze(IMG(:,:,:,:,:,2,:));
    mag3 = squeeze(IMG(:,:,:,:,:,1,:)); clear IMG;
    warning('on','all');

    MAG = double(mean(cat(5,mag1,mag2,mag3),5));
    clear mag1 mag2 mag3
    vx = double(vx); vy = double(vy); vz = double(vz);
end

nframes = h3.nphases;                                       % number of reconstructed frames
timeres = max(h3.tbl(:,h3.tblcols.ttime))/nframes;          % temporal resolution, in ms
fov = h3.fov;                                               % Field of view in cm
res = round([h3.nrows h3.ncols h3.nslices]);                % number of pixels in row,col,slices
VENC = max(h3.pevelocity)*10;                               % venc, in mm/s
pixdim = h3.pixdim;                                         % the reconstructed resolution
phasedir = h3.prepdir;
if strcmp(phasedir,'Anterior-Posterior')
    phasedir = 'AP';
end
if strcmp(phasedir,'Right-Left')
    phasedir = 'RL';
end
if strcmp(phasedir,'Foot-Head')
    phasedir = 'FH';
end
% the opposite phase-encoding polarity does not change the encoding axis
phasedir = strrep(strrep(strrep(phasedir,'Posterior-Anterior','AP'),'Left-Right','RL'),'Head-Foot','FH');
angulations = h3.tbl(1,17:19);                              % the rotated axis, ap, fh, rl

%% velocity directions from the header
% vx: along dim 1 of the arrays, vy: along dim 2, vz: through-plane.
% Which axis each velocity file encodes, the scaling and the signs follow from
% the header and the image geometry, see parrecStandardVelocity below.
% (delayed recon: the velocities were stored by header entry (RL, AP, FH) and
% are already in mm/s)
if delayedReconFlag
    hdrV = hv;
else
    hdrV = {h1, h2, h3};
end
[vx, vy, vz, ori, angulations, VENC] = parrecStandardVelocity(vx, vy, vz, hdrV, h3, phasedir, angulations, ...
    parrecRowsAreAP(h3), delayedReconFlag);
ori.angulations = angulations;

%%
v = cat(5,vx,vy,vz); v = permute(v, [1 2 3 5 4]);
clear vx vy vz
% (the velocities are already scaled to mm/s: delayed recon on export, standard
% recon per file with the venc of that file in parrecStandardVelocity)

% take the means
vMean = mean(v,5);
MAG = MAG./max(MAG(:));

[magWeightVel, angio] = calc_angio(MAG, v, VENC);

disp('Load Data finished');
return

%% ------------------------------------------------------------------------
function rowsAP = parrecRowsAreAP(h)
% Axial scans: do the image rows (array dim 1) run along A-P (and the columns
% along R-L), or the other way round? Decided from the physical size of the
% matrix compared with the FOV (ap, fh, rl) in the par header. NaN if this cannot
% be decided (square matrix and FOV).
rowExt = h.nrows * h.pixdim(2);          % extent of the rows direction (mm)
colExt = h.ncols * h.pixdim(1);          % extent of the columns direction (mm)
fovAP  = h.fov(1);  fovRL = h.fov(3);
dAP = abs(rowExt - fovAP) + abs(colExt - fovRL);   % mismatch if rows = AP
dRL = abs(rowExt - fovRL) + abs(colExt - fovAP);   % mismatch if rows = RL
if abs(dAP - dRL) < 0.05 * max(fovAP, fovRL)
    rowsAP = NaN;                        % (nearly) square FOV / matrix: cannot be decided from the size
else
    rowsAP = dAP < dRL;
end
%% ------------------------------------------------------------------------
function [vx, vy, vz, ori, angulations, VENC] = parrecStandardVelocity(vx, vy, vz, hdr, h3, phasedir, angulations, rowsAP, prescaled)
% PAR/REC reconstruction with three velocity files (standard: files _1, _2, _3;
% delayed recon: one file per header entry, already scaled, prescaled = true).
%
% 1) Which patient axis each velocity file holds. Standard recon: files _1, _2, _3
%    hold the readout (M), phase (P) and slice (S) direction, in this order
%    (checked on sagittal, coronal and axial scans). The 'Phase encoding
%    velocity' triplet of the header is NOT used to find the axis: its entry
%    for each file moves around with the orientation (e.g. axial AP-phase scan:
%    entries 2, 1, 3; sagittal: 3, 2, 1), so it is only compared with the
%    patterns seen so far and a warning is given if it differs. Delayed recon:
%    the files are stored by header entry, which is read as RL, AP, FH.
%    The venc of each file is used to scale that file.
% 2) The array dimensions follow the standard image display: axial rows A->P and
%    columns R->L (rows R->L if the size of the matrix says so), sagittal rows
%    H->F and columns A->P, coronal rows H->F and columns R->L, slices along the
%    slice stepping direction. The phase-encoding direction only decides which
%    file holds which axis, not how the images are stored.
% 3) Velocity is positive towards L, P and H (patient axes x = left,
%    y = posterior, z = head), as for the Philips dicoms. A dimension that runs
%    towards R, A or F therefore gets a sign change. The sign of the through-plane
%    direction comes from the per-slice offcentre in the PAR table.
files = {vx, vy, vz};

%% venc and encoded axis of each file
venc = zeros(1,3); slot = zeros(1,3); nnzSlots = zeros(1,3);
for k = 1:3
    pv = double(hdr{k}.pevelocity(:))';
    pv = abs(pv(1:min(3,numel(pv))));
    nnzSlots(k) = nnz(pv);
    [venc(k), slot(k)] = max(pv);                      % cm/s
end
slotAxis = {'rl','ap','fh'};                           % order of the header triplet
headerOK = all(venc > 0) && isequal(sort(slot),[1 2 3]);
if headerOK && any(nnzSlots ~= 1)
    warning('PAR header has more than one velocity-encoding direction in a file, using the strongest');
end
if ~headerOK
    warning(['PAR header does not give one velocity-encoding direction per file, ' ...
        'assuming files _1, _2, _3 = readout, phase, slice']);
    venc(venc == 0) = max(venc);
    if prescaled, venc(:) = max(venc); end
end
% scale to mm/s (raw values span +/-3142 for +/-venc)
if ~prescaled
    for k = 1:3
        files{k} = (files{k}./3142)*venc(k)*10;
    end
end
VENC = max(venc)*10;                                   % mm/s

%% patient axes of the array dimensions
switch h3.tbl(1,26)     % orientation number (1 - axial, 2 - sagittal, 3 - coronal)
    case 1
        ori.label = 'axial';    inPlane = {'ap','rl'}; sliceAx = 'fh'; defPhase = 'AP';
    case 2
        ori.label = 'sagittal'; inPlane = {'ap','fh'}; sliceAx = 'rl'; defPhase = 'AP';
    case 3
        ori.label = 'coronal';  inPlane = {'rl','fh'}; sliceAx = 'ap'; defPhase = 'RL';
    otherwise
        error('unknown slice orientation in PAR header');
end
phaseAx = lower(phasedir);
if ~any(strcmp(phaseAx, inPlane))
    warning('phase-encoding direction %s is not in the %s plane, assuming %s', phasedir, ori.label, defPhase);
    phaseAx = lower(defPhase);
end
measAx = inPlane{~strcmp(inPlane, phaseAx)};
roleAxis = {measAx, phaseAx, sliceAx};                 % axes of M, P, S
if prescaled
    fileAxis = slotAxis;                               % delayed recon: stored by header entry (RL, AP, FH)
else
    fileAxis = roleAxis;                               % standard recon: readout, phase, slice
    % header entry of each file seen so far for the standard recon (orientation, phase direction)
    known = struct('a1AP',[2 1 3], 'a2AP',[3 2 1], 'a3RL',[3 1 2]);
    key = sprintf('a%d%s', h3.tbl(1,26), upper(phaseAx));
    if headerOK
        if isfield(known,key) && ~isequal(slot, known.(key))
            warning(['The velocity-encoding entries of the PAR headers (%d %d %d) differ from earlier ' ...
                '%s scans with %s phase encoding (%d %d %d): the files may not be in readout/phase/slice ' ...
                'order, check the velocity directions'], slot, ori.label, upper(phaseAx), known.(key));
        elseif ~isfield(known,key)
            fprintf('Velocity-encoding entries of the PAR headers: %d %d %d (%s, %s phase encoding, not seen before)\n', ...
                slot, ori.label, upper(phaseAx));
        end
    end
end

% axes along the array dimensions: standard image display
switch h3.tbl(1,26)
    case 1
        if isnan(rowsAP), rowsAP = true; end           % size of the matrix cannot tell: rows run A->P
        if rowsAP, dimAxis = {'ap','rl',sliceAx}; else, dimAxis = {'rl','ap',sliceAx}; end
    case 2
        dimAxis = {'fh','ap',sliceAx};
    case 3
        dimAxis = {'fh','rl',sliceAx};
end

%% direction of increasing index along each array dimension
% +1: towards L, P or H (the positive velocity directions), -1: towards R, A or F.
% In the image plane the array runs A->P, R->L and H->F.
dirSign = zeros(1,3);
inPlaneDir = struct('ap',1,'rl',1,'fh',-1);
dirSign(1) = inPlaneDir.(dimAxis{1});
dirSign(2) = inPlaneDir.(dimAxis{2});
% through the plane: from the stepping of the slice offcentre (ap, fh, rl = columns 20, 21, 22)
colOff = struct('ap',20,'fh',21,'rl',22);
dirSign(3) = 0;
% (compare with the first row of another slice: in delayed recon tables row 2 is the
% phase image of the same slice)
i2 = find(h3.tbl(:,1) ~= h3.tbl(1,1), 1);
if ~isempty(i2) && h3.nslices > 1
    dirSign(3) = sign(h3.tbl(i2,colOff.(sliceAx)) - h3.tbl(1,colOff.(sliceAx)));
end
if dirSign(3) == 0                                     % single slice or no stepping: use the patient position
    if strcmp(sliceAx,'fh') && any(strncmpi(h3.position, {'FFS','FFP'}, 3))
        dirSign(3) = -1;
    else
        dirSign(3) = 1;
    end
end
if ~strncmpi(h3.position,'HFS',3)
    warning(['Patient position %s: the image axes were only checked for HFS, ' ...
        'check the velocity directions (e.g. flow in the descending aorta)'], h3.position);
end

%% assign files to array dimensions
labels = struct('ap',{{'P-A','A-P'}},'rl',{{'L-R','R-L'}},'fh',{{'H-F','F-H'}});
dimLabel = cell(1,3); vOut = cell(1,3); fileUsed = zeros(1,3);
for dd = 1:3
    f = find(strcmp(fileAxis, dimAxis{dd}));            % file encoding the axis of this dimension
    % labels: first entry = index runs towards A, R or F (sign -1), second = towards P, L or H (sign +1)
    lab = labels.(dimAxis{dd});
    dimLabel{dd} = lab{(dirSign(dd) > 0) + 1};
    vOut{dd} = dirSign(dd)*files{f};
    fileUsed(dd) = f;
end
vx = vOut{1}; vy = vOut{2}; vz = vOut{3};
ori.vxlabel = dimLabel{1}; ori.vylabel = dimLabel{2}; ori.vzlabel = dimLabel{3};
fprintf('PAR velocity: vx = %+d * file _%d (%s, %s), vy = %+d * file _%d (%s, %s), vz = %+d * file _%d (%s, %s)\n', ...
    dirSign(1), fileUsed(1), upper(dimAxis{1}), dimLabel{1}, ...
    dirSign(2), fileUsed(2), upper(dimAxis{2}), dimLabel{2}, ...
    dirSign(3), fileUsed(3), upper(dimAxis{3}), dimLabel{3});

%% angulations in the order of the array dimensions
switch h3.tbl(1,26)
    case 1
        angulations = [angulations(3) angulations(1) angulations(2)];                  % rl, ap, fh
        if strcmp('RL',phasedir), angulations = [angulations(2) angulations(1) angulations(3)]; end
    case 2
        angulations = [angulations(2) angulations(1) angulations(3)];                  % fh, ap, rl
        if ~strcmp('AP',phasedir), angulations = [angulations(2) angulations(1) angulations(3)]; end
    case 3
        angulations = [angulations(2) angulations(3) angulations(1)];                  % fh, rl, ap
        if ~strcmp('RL',phasedir), angulations = [angulations(2) angulations(1) angulations(3)]; end
end