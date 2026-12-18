function test_loadDicom4DFlow()
% test_loadDicom4DFlow  Synthetic DICOM tests of loadDicom4DFlow and fastDicomRead
%
% Writes small 4D flow scans with dicomwrite, following the conventions of each vendor, and checks
% the loaded volumes against the velocity field they were made from:
%   1. Philips, axial, 4 series (magnitude + 3 phase), (2001,101A) directions, implicit VR
%   2. Philips, oblique double angulation (encoding along the image axes, tagged RL, AP, FH), everything in one folder, shuffled file names,
%      explicit VR, one series per direction with the magnitude in the first one
%   3. Siemens, coronal, phase 0..4095 (slope 2, intercept -4096), (0051,1014) strings, plus a
%      localizer that must be ignored: compared with the mapping of the former loadSiemensDicom
%   4. United Imaging, sagittal, standard VelocityEncodingDirection (one of them negative),
%      slices stored in reverse order
%   5. enhanced (multi-frame) MR, one file, standard functional groups; and Philips enhanced,
%      oblique, nominal directions in VelocityEncodingDirection
%   6. two scans in one folder: the list of scans, and 'Scan'
%   7. no directions in the headers: the fallback is reported in loadInfo.warnings
% plus fastDicomRead against dicominfo on the written files.
%
% Run from anywhere: test_loadDicom4DFlow

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
root = fullfile(tempdir, 'loadDicom4DFlow_test');
if exist(root, 'dir'), rmdir(root, 's'); end
mkdir(root);

nFail = 0;
nFail = nFail + runCase(@casePhilipsAxial,   fullfile(root, 'philips_axial'));
nFail = nFail + runCase(@casePhilipsOblique, fullfile(root, 'philips_oblique'));
nFail = nFail + runCase(@casePhilipsPhaseRecon, fullfile(root, 'philips_phase_recon'));
nFail = nFail + runCase(@caseSiemensCoronal, fullfile(root, 'siemens_coronal'));
nFail = nFail + runCase(@caseUIHSagittal,    fullfile(root, 'uih_sagittal'));
nFail = nFail + runCase(@caseEnhanced,       fullfile(root, 'enhanced'));
nFail = nFail + runCase(@casePhilipsEnhancedOblique, fullfile(root, 'philips_enhanced_oblique'));
nFail = nFail + runCase(@caseTwoScans,       fullfile(root, 'two_scans'));
nFail = nFail + runCase(@caseFallbackWarnings, fullfile(root, 'fallback'));
nFail = nFail + runCase(@caseFastRead,       root);
fprintf('\n==== %d failed ====\n', nFail);
if nFail > 0, error('test_loadDicom4DFlow: %d failed', nFail); end
end

function nFail = runCase(fn, folder)
name = func2str(fn);
fprintf('\n==== %s ====\n', name);
try
    fn(folder);
    fprintf('PASS %s\n', name);
    nFail = 0;
catch ME
    fprintf(2, 'FAIL %s: %s\n', name, ME.message);
    for q = 1:min(3, numel(ME.stack))
        fprintf(2, '   at %s line %d\n', ME.stack(q).name, ME.stack(q).line);
    end
    nFail = 1;
end
end

% =========================================================================
% Cases
% =========================================================================
function casePhilipsAxial(folder)
G = geometry([1 0 0], [0 1 0]);
venc = 150;                                             % cm/s
enc = eye(3);                                           % RL, AP, FH towards L, P, H
for g = 1:3
    S(g) = series(sprintf('PCA_P_%s', char(string(g))), 10 + g, 'ORIGINAL\PRIMARY\VELOCITY MAP\P\PCA'); %#ok<AGROW>
    S(g).extra.Private_2001_101a = typecast(single(venc*enc(g,:)), 'uint8')';
end
writeScan(folder, G, S, enc, 'philips', venc, 'implicit', 'perSeries');
checkLoad(folder, G, 'philips', venc, 1);
end

function casePhilipsOblique(folder)
R = rotz(20)*rotx(25);                                  % double angulation
G = geometry(R(:,1)', R(:,2)');
venc = 120;
tag = eye(3);                                           % PC velocity: RL, AP, FH
% Philips encodes along the image axes; the tag names the closest patient axis. Here:
% RL -> row axis [.94 .34 0], AP -> column axis [-.31 .85 .42], FH -> normal [.14 -.40 .91]
enc = [G.rowVec; G.colVec; G.nrm];
for g = 1:3
    S(g) = series('4D_flow', 20 + g, 'ORIGINAL\PRIMARY\VELOCITY MAP\P\PCA'); %#ok<AGROW>
    S(g).extra.Private_2001_101a = typecast(single(venc*tag(g,:)), 'uint8')';
end
writeScan(folder, G, S, enc, 'philips', venc, 'explicit', 'flat');
checkLoad(folder, G, 'philips', venc, 1);
end

function casePhilipsPhaseRecon(folder)
% offline reconstruction: phase in mrad (intercept -3142, slope 2*3142/4095, RescaleType
% 'normalized'), the VENC only in the PC velocity (2001,101A); one folder per direction
G = geometry([0.714839 0.6136 -0.33541], [-0.556006 0.20783 -0.804776]);
venc = 150;
tag = [0 0 1; 1 0 0; 0 1 0];                       % PC velocity: FH, RL, AP (as the fetal scan)
% encoded image axes as found by comparing that scan with its PAR/REC: FH -> minus the column
% axis, RL -> row axis, AP -> slice normal
enc = [-G.colVec; G.rowVec; G.nrm];
for g = 1:3
    S(g) = series('GT4d_flow', 1, 'ORIGINAL\PRIMARY\P_FFE\P\FFE'); %#ok<AGROW>
    S(g).extra.Private_2001_101a = typecast(single(venc*tag(g,:)), 'uint8')';
end
writeScan(folder, G, S, enc, 'philips_phase', venc, 'explicit', 'perSeries');
checkLoad(folder, G, 'philips', venc, 1);
end

function caseSiemensCoronal(folder)
G = geometry([1 0 0], [0 0 -1]);                        % Siemens coronal: rows run head to foot
venc = 100;
labels = {'rl','fh','through'};
S = struct([]);
for g = 1:3
    S = [S series('fl3d_4dflow_P', 30 + g, 'ORIGINAL\PRIMARY\P\RETRO\DIS2D')]; %#ok<AGROW>
    S(g).extra.Private_0051_1014 = sprintf('v%d_%s', venc, labels{g});
end
% the raw phase of each series is any field; the former loadSiemensDicom (checked to agree) maps a
% coronal scan to
%   vx (dim 1) = -P_fh, vy (dim 2) = P_rl, vz (dim 3) = -P_through
% (slices stored along +normal, so its slice flip does not apply)
writeScan(folder, G, S, [], 'siemens', venc, 'implicit', 'perSeries');
writeLocalizer(fullfile(folder, 'localizer'));
[~, ~, ~, ~, ~, v] = loadDicom4DFlow(folder);
[Pr, ~] = rawFields(G);
exp1 = -Pr{2};  exp2 = Pr{1};  exp3 = -Pr{3};
tol = venc*10/2048 + 0.5;
compare(squeeze(v(:,:,:,1,:)), exp1, tol, 'Siemens dim 1');
compare(squeeze(v(:,:,:,2,:)), exp2, tol, 'Siemens dim 2');
compare(squeeze(v(:,:,:,3,:)), exp3, tol, 'Siemens dim 3');
end

function caseUIHSagittal(folder)
G = geometry([0 1 0], [0 0 -1]);
G.reverseSlices = true;
venc = 200;
enc = [0 -1 0; 0 0 1; 1 0 0];                           % AP measured towards A
S = struct([]);
for g = 1:3
    S = [S series('flow_UIH', 40 + g, 'ORIGINAL\PRIMARY\PHASE\P\ND')]; %#ok<AGROW>
    S(g).extra.VelocityEncodingDirection = enc(g,:);
    S(g).extra.VelocityEncodingMaximumValue = venc;
end
writeScan(folder, G, S, enc, 'uih', venc, 'explicit', 'perSeries');
checkLoad(folder, G, 'uih', venc, 1);
end

function caseEnhanced(folder)
G = geometry([1 0 0], [0 1 0]);
writeEnhanced(folder, G, 'TestVendor', eye(3), eye(3), 150);
checkLoad(folder, G, 'unknown', 150, 1);
end

function casePhilipsEnhancedOblique(folder)
% Philips enhanced: the standard VelocityEncodingDirection holds the nominal axes RL, AP, FH, the
% phase is encoded along the image axes (as the PC velocity of the classic Philips dicoms)
R = rotz(20)*rotx(25);
G = geometry(R(:,1)', R(:,2)');
tag = eye(3);                                           % RL, AP, FH
enc = [G.rowVec; G.colVec; G.nrm];                      % RL -> row axis, AP -> column axis, FH -> normal
writeEnhanced(folder, G, 'Philips', tag, enc, 150);
checkLoad(folder, G, 'unknown', 150, 1);
end

function caseTwoScans(folder)
% two scans with the same geometry in one folder (a repeated scan): series 11-13 and 21-23
G = geometry([1 0 0], [0 1 0]);
vencs = [150 100];
for s = 1:2
    S = struct([]);
    for g = 1:3
        S = [S series(sprintf('flow_%d', s), 10*s + g, 'ORIGINAL\PRIMARY\VELOCITY MAP\P\PCA')]; %#ok<AGROW>
        e = zeros(1,3);  e(g) = vencs(s);
        S(g).extra.Private_2001_101a = typecast(single(e), 'uint8')';
    end
    writeScan(folder, G, S, eye(3), 'philips', vencs(s), 'implicit', 'perSeries');
end
try
    loadDicom4DFlow(folder);
    error('test:noError', 'loading without ''Scan'' should stop with the list of scans');
catch ME
    assert(strcmp(ME.identifier, 'loadDicom4DFlow:severalScans'), 'unexpected error: %s', ME.message);
    assert(contains(ME.message, 'flow_1') && contains(ME.message, 'flow_2'), 'the list does not name both scans');
    fprintf('  without ''Scan'': %s\n', strtok(ME.message, newline));
end
[~, ~, ~, ~, ~, ~, ~, ~, ~, ~, VENC, ~, info] = loadDicom4DFlow(folder, 'Scan', 2);
assert(VENC == 1000, 'Scan 2: VENC %g, expected 1000', VENC);
assert(any(contains(info.summary, 'flow_2')), 'the summary does not name the loaded scan');
checkLoad(folder, G, 'philips', 100, 1, 'Scan', 2);
end

function caseFallbackWarnings(folder)
% no velocity encoding direction in the headers: the series order is assumed, and said so
G = geometry([1 0 0], [0 1 0]);
venc = 150;
S = struct([]);
for g = 1:3
    S = [S series('flow', 60 + g, 'ORIGINAL\PRIMARY\PHASE\P\ND')]; %#ok<AGROW>
    S(g).extra.VelocityEncodingMaximumValue = venc;
end
writeScan(folder, G, S, eye(3), 'uih', venc, 'implicit', 'perSeries');
[~, ~, ~, ~, ~, v, ~, ~, ~, ~, ~, ~, info] = loadDicom4DFlow(folder);
assert(numel(info.warnings) == 1 && contains(info.warnings{1}, 'order RL, AP, FH'), ...
    'expected the series-order warning, got: %s', strjoin(info.warnings, ' | '));
fprintf('  warning: %s\n', info.warnings{1});
[~, V] = fieldAt(G);
compare(squeeze(v(:,:,:,1,:)), V(:,:,:,:,2), venc*10/4095 + 0.5, 'velocity dim 1');
end

% enhanced (multi-frame) scan in one file: magnitude + 3 phase sets, standard functional groups;
% tag: VelocityEncodingDirection written in the headers (rows), enc: direction actually encoded
function writeEnhanced(folder, G, manufacturer, tag, enc, venc)
mkdir(folder);
[~, V] = fieldAt(G);
nFr = 4*G.ns*G.nf;
img = zeros(G.rows, G.cols, 1, nFr, 'uint16');
pf = struct();  q = 0;
slope = 2*venc/4095;
for g = 0:3                                             % 0: magnitude
    for k = 1:G.ns
        for t = 1:G.nf
            q = q + 1;
            it = struct('PlanePositionSequence', struct('Item_1', struct('ImagePositionPatient', G.ipp(k,:)')), ...
                'CardiacSynchronizationSequence', struct('Item_1', struct('NominalCardiacTriggerDelayTime', G.trig(t))));
            if g == 0
                img(:,:,1,q) = uint16(1000 + 10*k + t);
                it.MRImageFrameTypeSequence = struct('Item_1', struct('FrameType', 'ORIGINAL\PRIMARY\M_PCA\NONE', ...
                    'ComplexImageComponent', 'MAGNITUDE'));
                it.PixelValueTransformationSequence = struct('Item_1', struct('RescaleSlope', 1, 'RescaleIntercept', 0, ...
                    'RescaleType', 'US'));
            else
                P = sum(V(:,:,k,t,:) .* reshape(enc(g,:), 1,1,1,1,3), 5)/10;       % cm/s
                img(:,:,1,q) = uint16(round((P + venc)/slope));
                it.MRImageFrameTypeSequence = struct('Item_1', struct('FrameType', 'ORIGINAL\PRIMARY\VELOCITY\NONE', ...
                    'ComplexImageComponent', 'PHASE'));
                it.PixelValueTransformationSequence = struct('Item_1', struct('RescaleSlope', slope, ...
                    'RescaleIntercept', -venc, 'RescaleType', 'US'));
                it.MRVelocityEncodingSequence = struct('Item_1', struct('VelocityEncodingDirection', tag(g,:)', ...
                    'VelocityEncodingMaximumValue', venc));
            end
            pf.(sprintf('Item_%d', q)) = it;
        end
    end
end
shared = struct('Item_1', struct( ...
    'PlaneOrientationSequence', struct('Item_1', struct('ImageOrientationPatient', [G.rowVec G.colVec]')), ...
    'PixelMeasuresSequence', struct('Item_1', struct('PixelSpacing', G.ps', 'SliceThickness', G.dz))));
meta = struct('SOPClassUID', '1.2.840.10008.5.1.4.1.1.4.1', 'Modality', 'MR', 'Manufacturer', manufacturer, ...
    'SeriesInstanceUID', dicomuid, 'StudyInstanceUID', dicomuid, 'SeriesNumber', 50, ...
    'SeriesDescription', 'enhanced 4D flow', 'ImageType', 'ORIGINAL\PRIMARY\MIXED\NONE', ...
    'NumberOfFrames', nFr, 'PerFrameFunctionalGroupsSequence', pf, 'SharedFunctionalGroupsSequence', shared, ...
    'ImageOrientationPatient', [G.rowVec G.colVec]', 'PixelSpacing', G.ps');
dicomwrite(img, fullfile(folder, 'enhanced.dcm'), meta, 'CreateMode', 'copy');
info = dicominfo(fullfile(folder, 'enhanced.dcm'));
assert(isfield(info, 'PerFrameFunctionalGroupsSequence'), 'dicomwrite did not keep the functional groups');
end

function caseFastRead(folder)
% fastDicomRead against dicominfo, on every file of a case
L = dir(fullfile(folder, '**', '*.dcm'));
L = L(~contains({L.folder}, 'enhanced'));
fields = {'ImageType','Manufacturer','SeriesDescription','SeriesInstanceUID','SeriesNumber','TriggerTime', ...
    'ImagePositionPatient','ImageOrientationPatient','Rows','Columns','PixelSpacing','RescaleSlope', ...
    'RescaleIntercept','SliceThickness'};
for k = 1:numel(L)
    f = fullfile(L(k).folder, L(k).name);
    [a, img] = fastDicomRead(f, true);
    b = dicominfo(f);
    assert(~isempty(a), 'fastDicomRead returned nothing for %s', f);
    for q = 1:numel(fields)
        if ~isfield(b, fields{q}), continue, end
        x = a.(fields{q});  y = b.(fields{q});
        if ischar(y)
            assert(strcmp(strtrim(x), strtrim(y)), '%s differs: %s / %s', fields{q}, x, y);
        else
            assert(max(abs(double(x(:)) - double(y(:)))) < 1e-6, '%s differs', fields{q});
        end
    end
    assert(isequal(img, dicomread(f)), 'pixels differ in %s', f);
end
fprintf('  fastDicomRead = dicominfo / dicomread on %d files\n', numel(L));
end

% =========================================================================
% Writing
% =========================================================================
function G = geometry(rowVec, colVec)
G.rows = 12;  G.cols = 10;  G.ns = 6;  G.nf = 5;
G.ps = [1.5 1.25];  G.dz = 2;
G.rowVec = rowVec(:)'/norm(rowVec);  G.colVec = colVec(:)'/norm(colVec);
G.nrm = cross(G.rowVec, G.colVec);
G.origin = [-30 -40 25];
G.ipp = G.origin + (0:G.ns-1)'*G.dz*G.nrm;
G.trig = 20 + (0:G.nf-1)*45.5;
G.reverseSlices = false;
end

function S = series(desc, num, imageType)
S = struct('desc', desc, 'num', num, 'imageType', imageType, 'uid', dicomuid, 'extra', struct());
end

% patient position of every voxel [rows cols slices 3] and velocity field (mm/s) [r c s t 3]
function [X, V] = fieldAt(G)
[ii, jj, kk] = ndgrid(0:G.rows-1, 0:G.cols-1, 0:G.ns-1);
X = zeros(G.rows, G.cols, G.ns, 3);
for a = 1:3
    X(:,:,:,a) = G.origin(a) + ii*G.ps(1)*G.colVec(a) + jj*G.ps(2)*G.rowVec(a) + kk*G.dz*G.nrm(a);
end
b = [100 -200 300];                                     % mm/s, along L, P, H
A = [2 -1 0.5; 1 3 -2; -1.5 0.5 2.5];                   % (mm/s)/mm
V = zeros(G.rows, G.cols, G.ns, G.nf, 3);
for t = 1:G.nf
    w = 1 + 0.5*sin(2*pi*(t-1)/G.nf);
    for a = 1:3
        V(:,:,:,t,a) = w*(b(a) + A(a,1)*X(:,:,:,1) + A(a,2)*X(:,:,:,2) + A(a,3)*X(:,:,:,3));
    end
end
end

% three arbitrary phase fields (mm/s) for the cases compared with a legacy mapping
function [Pr, X] = rawFields(G)
[X, V] = fieldAt(G);
Pr = {V(:,:,:,:,1), 0.5*V(:,:,:,:,2) + 40, -0.7*V(:,:,:,:,3) + 15};
end

% writes magnitude + 3 phase series; enc: encoding directions (rows, patient axes), or [] for the
% raw fields of rawFields
function writeScan(folder, G, S, enc, vendor, venc, vr, layout)
mkdir(folder);
[~, V] = fieldAt(G);
if isempty(enc), Pr = rawFields(G); end
manu = struct('philips', 'Philips Medical Systems', 'philips_phase', 'Philips Healthcare', ...
    'siemens', 'SIEMENS', 'uih', 'UIH', 'ge', 'GE MEDICAL SYSTEMS');
ts = '1.2.840.10008.1.2';  if strcmp(vr, 'explicit'), ts = '1.2.840.10008.1.2.1'; end
M = series('magnitude', S(1).num, strrep(S(1).imageType, '\P\', '\M\'));
if strcmp(layout, 'flat')                               % Philips: magnitude in the first phase series
    M.uid = S(1).uid;  M.desc = S(1).desc;  M.extra = S(1).extra;
end
all = [M S];
n = 0;
for g = 0:3
    s = all(g+1);
    if strcmp(layout, 'perSeries')
        sub = fullfile(folder, sprintf('%02d_%s', s.num, s.desc));
    else
        sub = folder;
    end
    if ~exist(sub, 'dir'), mkdir(sub); end
    ks = 1:G.ns;  if G.reverseSlices, ks = fliplr(ks); end
    for k = ks
        for t = 1:G.nf
            meta = struct('SOPClassUID', '1.2.840.10008.5.1.4.1.1.4', 'Modality', 'MR', ...
                'Manufacturer', manu.(vendor), 'SeriesInstanceUID', s.uid, 'StudyInstanceUID', '1.2.3.4', ...
                'SeriesNumber', s.num, 'SeriesDescription', s.desc, 'ImageType', s.imageType, ...
                'TriggerTime', G.trig(t), 'ImagePositionPatient', G.ipp(k,:)', ...
                'ImageOrientationPatient', [G.rowVec G.colVec]', 'PixelSpacing', G.ps', ...
                'SliceThickness', G.dz, 'SliceLocation', G.ipp(k,:)*G.nrm', 'InstanceNumber', n + 1);
            fn = fieldnames(s.extra);
            for q = 1:numel(fn), meta.(fn{q}) = s.extra.(fn{q}); end
            if g == 0
                img = uint16(1000 + 20*k + 3*t + zeros(G.rows, G.cols));
                meta.RescaleSlope = 1;  meta.RescaleIntercept = 0;
            else
                if isempty(enc)
                    P = Pr{g}(:,:,k,t);                                 % mm/s
                else
                    P = sum(V(:,:,k,t,:) .* reshape(enc(g,:), 1,1,1,1,3), 5);
                end
                switch vendor
                    case 'siemens'                                      % phase: 0..4095, slope 2, intercept -4096
                        img = uint16(round((P/(venc*10)*4096 + 4096)/2));
                        meta.RescaleSlope = 2;  meta.RescaleIntercept = -4096;
                    case 'philips_phase'                                % phase in mrad, -pi..pi
                        slope = 2*3142/4095;
                        img = uint16(round((P/(venc*10)*3142 + 3142)/slope));
                        meta.RescaleSlope = slope;  meta.RescaleIntercept = -3142;
                    otherwise                                           % velocity, cm/s
                        slope = 2*venc/4095;
                        img = uint16(round((P/10 + venc)/slope));
                        meta.RescaleSlope = slope;  meta.RescaleIntercept = -venc;
                end
            end
            n = n + 1;
            if strcmp(layout, 'flat')
                name = sprintf('IM_%05d.dcm', randi(1e5)*10 + mod(n, 10));    % file order says nothing
                while exist(fullfile(sub, name), 'file'), name = sprintf('IM_%05d.dcm', randi(1e6)); end
            else
                name = sprintf('IM_%04d.dcm', n);
            end
            dicomwrite(img, fullfile(sub, name), meta, 'CreateMode', 'copy', 'WritePrivate', true, ...
                'TransferSyntax', ts);
        end
    end
end
end

function writeLocalizer(folder)
mkdir(folder);
for k = 1:3
    meta = struct('SOPClassUID', '1.2.840.10008.5.1.4.1.1.4', 'Modality', 'MR', 'Manufacturer', 'SIEMENS', ...
        'SeriesInstanceUID', '1.2.3.99', 'SeriesNumber', 1, 'SeriesDescription', 'localizer', ...
        'ImageType', 'ORIGINAL\PRIMARY\M\ND', 'ImagePositionPatient', [0; 0; 10*k], ...
        'ImageOrientationPatient', [1 0 0 0 1 0]', 'PixelSpacing', [2; 2], 'RescaleSlope', 1, 'RescaleIntercept', 0);
    dicomwrite(uint16(magic(16)), fullfile(folder, sprintf('loc%d.dcm', k)), meta, 'CreateMode', 'copy');
end
fid = fopen(fullfile(folder, 'readme.txt'), 'w');  fprintf(fid, 'not dicom');  fclose(fid);
end

% =========================================================================
% Checks
% =========================================================================
function checkLoad(folder, G, vendor, venc, ~, varargin)
[nframes, res, ~, pixdim, timeres, v, MAG, ~, ~, vMean, VENC, ori, info] = loadDicom4DFlow(folder, varargin{:});
assert(isempty(info.warnings), 'unexpected loading warnings: %s', strjoin(info.warnings, ' | '));
assert(~isempty(info.summary), 'no loading summary');
assert(nframes == G.nf, 'nframes %d, expected %d', nframes, G.nf);
assert(isequal(res, [G.rows G.cols G.ns]), 'res %s', mat2str(res));
assert(max(abs(pixdim - [G.ps G.dz])) < 1e-6, 'pixdim %s', mat2str(pixdim));
assert(abs(timeres - mean(diff(G.trig))) < 1e-6, 'timeres %g', timeres);
assert(abs(VENC - venc*10) < 1e-6, 'VENC %g, expected %g', VENC, venc*10);
assert(isequal(size(v), [G.rows G.cols G.ns 3 G.nf]), 'size v %s', mat2str(size(v)));
assert(isequal(size(vMean), [G.rows G.cols G.ns 3]), 'size vMean');
% magnitude: 1000 + 20*slice + 3*frame, slice along +normal
expM = 1000 + 20*reshape(1:G.ns, 1,1,[]) + 3*reshape(1:G.nf, 1,1,1,[]);
if strcmp(vendor, 'unknown'), expM = 1000 + 10*reshape(1:G.ns, 1,1,[]) + reshape(1:G.nf, 1,1,1,[]); end
expM = repmat(expM, G.rows, G.cols);  expM = expM/max(expM(:));
compare(MAG, expM, 1e-6, 'magnitude');
% velocity along the image axes
[~, V] = fieldAt(G);
dimVec = [G.colVec; G.rowVec; G.nrm];
tol = venc*10/4095 + 0.5;
for d = 1:3
    expd = sum(V .* reshape(dimVec(d,:), 1,1,1,1,3), 5);
    compare(squeeze(v(:,:,:,d,:)), expd, tol, sprintf('velocity dim %d', d));
end
fprintf('  ori: %s, %s / %s / %s\n', ori.label, ori.vxlabel, ori.vylabel, ori.vzlabel);
end

function compare(a, b, tol, what)
assert(isequal(size(a), size(b)), '%s: size %s, expected %s', what, mat2str(size(a)), mat2str(size(b)));
err = max(abs(double(a(:)) - double(b(:))));
assert(err <= tol, '%s: max error %.3g (tolerance %.3g)', what, err, tol);
fprintf('  %-16s max error %.3g\n', what, err);
end

function R = rotx(a)
R = [1 0 0; 0 cosd(a) -sind(a); 0 sind(a) cosd(a)];
end

function R = rotz(a)
R = [cosd(a) -sind(a) 0; sind(a) cosd(a) 0; 0 0 1];
end
