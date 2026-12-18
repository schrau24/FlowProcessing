function [info, img] = fastDicomRead(file, wantPixels)
% fastDicomRead  Fast minimal DICOM reader: uncompressed little endian (implicit or explicit VR),
%                single frame
%
%   [info, img] = fastDicomRead(file, wantPixels)
%   info: struct with the fields listed below (names and types as in dicominfo), or [] when the
%         file is not of the supported kind (compressed, big endian, multi-frame, colour, not
%         DICOM): the caller then uses dicominfo / dicomread
%   img : the image [rows cols] (only if wantPixels)
%
% dicominfo / dicomread parse every element of every file in M code (several hundred elements with
% the private tags, looked up in the data dictionary) and build a large struct. For the few fields
% the 4D flow loaders use that is not needed: this reader walks through the top-level elements,
% keeps the bytes of the wanted tags and (optionally) takes the pixel data straight from the bytes
% of the file. A few tens of times faster.
%
% Used by loadDicom4DFlow.

if nargin < 2, wantPixels = true; end
info = [];  img = [];
fid = fopen(file, 'r');
if fid < 0, return, end
cleaner = onCleanup(@() fclose(fid));
if wantPixels
    b = fread(fid, Inf, '*uint8');
    [info, img] = parseDicomBytes(b, true);
else
    % header only: the first 16 kB, more if the header is longer
    nRead = 16384;
    while true
        fseek(fid, 0, 'bof');
        b = fread(fid, nRead, '*uint8');
        [info, ~, needMore] = parseDicomBytes(b, false);
        if ~needMore || numel(b) < nRead, break, end
        nRead = nRead*4;
    end
end
end

% -------------------------------------------------------------------------
function [info, img, needMore] = parseDicomBytes(b, wantPixels)
info = [];  img = [];  needMore = false;
nb = numel(b);
if nb < 140 || ~isequal(b(129:132)', uint8('DICM')), return, end

[wanted, names, kinds] = wantedTags();

% file meta information (explicit VR little endian): transfer syntax
p = 132;  ts = '';
while p + 8 <= nb && (double(b(p+1)) + 256*double(b(p+2))) == 2
    [~, e, len, hdr] = elemHeader(b, p, true);
    if e == 16
        ts = char(b(p+hdr+1:p+hdr+len))';  ts = strtrim(ts(ts ~= 0));
    end
    p = p + hdr + len;
end
if strcmp(ts, '1.2.840.10008.1.2')
    explicit = false;
elseif strcmp(ts, '1.2.840.10008.1.2.1')
    explicit = true;
else
    return                                  % compressed, big endian, deflated: not handled here
end

raw = cell(1, numel(wanted));
pixOff = 0;  pixLen = 0;  gotPix = false;
while p + 8 <= nb
    [g, e, len, hdr] = elemHeader(b, p, explicit);
    tag = g*65536 + e;
    if tag == 2145386512                    % (7FE0,0010) pixel data: the last element
        if len == 4294967295, return, end   % encapsulated (compressed)
        pixOff = p + hdr;  pixLen = len;  gotPix = true;
        break
    end
    if len == 4294967295                    % sequence of undefined length: skip it
        p = skipUndefined(b, p + hdr, explicit);
        continue
    end
    k = find(tag == wanted, 1);
    if ~isempty(k)
        if p + hdr + len > nb, needMore = true; return, end
        raw{k} = b(p+hdr+1:p+hdr+len);
    end
    p = p + hdr + len;
end
if ~gotPix
    needMore = true;                        % the header is longer than the bytes that were read
    return
end

% ---- the fields, with the names and types of dicominfo
info = struct();
for k = 1:numel(wanted)
    r = raw{k};
    if isempty(r), continue, end
    switch kinds{k}
        case 'str', info.(names{k}) = rawStr(r);
        case 'num', info.(names{k}) = rawNum(r);
        case 'us',  info.(names{k}) = double(r(1)) + 256*double(r(2));
        case 'ss',  info.(names{k}) = double(typecast(r(1:2), 'int16'));
        case 'fd'
            n = floor(numel(r)/8);
            info.(names{k}) = typecast(r(1:8*n), 'double');
        case 'raw', info.(names{k}) = r(:);
    end
end
if (isfield(info,'NumberOfFrames') && info.NumberOfFrames > 1) || ...
        (isfield(info,'SamplesPerPixel') && info.SamplesPerPixel ~= 1)
    info = [];  return                      % multi-frame or colour: not handled here
end

% ---- pixels
if wantPixels
    if ~isfield(info,'Rows') || ~isfield(info,'Columns') || ~isfield(info,'BitsAllocated')
        info = [];  return
    end
    rows = info.Rows;  cols = info.Columns;  bits = info.BitsAllocated;
    pixRep = 0;  if isfield(info,'PixelRepresentation'), pixRep = info.PixelRepresentation; end
    nBytes = rows*cols*bits/8;
    if (bits ~= 16 && bits ~= 8) || pixLen < nBytes || pixOff + nBytes > nb, info = []; return, end
    dat = b(pixOff+1:pixOff+nBytes);
    if bits == 16
        if pixRep == 1, img = typecast(dat, 'int16'); else, img = typecast(dat, 'uint16'); end
    elseif pixRep == 1
        img = typecast(dat, 'int8');
    else
        img = dat;
    end
    img = reshape(img, [cols rows]).';
end
end

% -------------------------------------------------------------------------
% The tags that are kept: tag number, dicominfo field name, how to decode the bytes
function [wanted, names, kinds] = wantedTags()
persistent W N K
if isempty(W)
    T = { ...
        '00080008', 'ImageType',                    'str'
        '00080070', 'Manufacturer',                 'str'
        '0008103E', 'SeriesDescription',            'str'
        '00089208', 'ComplexImageComponent',        'str'
        '00180024', 'SequenceName',                 'str'
        '00180050', 'SliceThickness',               'num'
        '00181030', 'ProtocolName',                 'str'
        '00181060', 'TriggerTime',                  'num'
        '00189090', 'VelocityEncodingDirection',    'fd'
        '00189217', 'VelocityEncodingMaximumValue', 'fd'
        '0020000E', 'SeriesInstanceUID',            'str'
        '00200011', 'SeriesNumber',                 'num'
        '00200032', 'ImagePositionPatient',         'num'
        '00200037', 'ImageOrientationPatient',      'num'
        '00201041', 'SliceLocation',                'num'
        '00211129', 'Private_0021_1129',            'str'   % Siemens (XA): velocity encoding string
        '00280002', 'SamplesPerPixel',              'us'
        '00280008', 'NumberOfFrames',               'num'
        '00280010', 'Rows',                         'us'
        '00280011', 'Columns',                      'us'
        '00280030', 'PixelSpacing',                 'num'
        '00280100', 'BitsAllocated',                'us'
        '00280103', 'PixelRepresentation',          'us'
        '00281052', 'RescaleIntercept',             'num'
        '00281053', 'RescaleSlope',                 'num'
        '0043102F', 'Private_0043_102f',            'ss'    % GE: 0 magnitude, 1 phase, 2 real, 3 imaginary
        '00511014', 'Private_0051_1014',            'str'   % Siemens: velocity encoding string, e.g. v150_through
        '2001101A', 'Private_2001_101a',            'raw'   % Philips PC velocity: 3 floats
        };
    W = hex2dec(T(:,1))';  N = T(:,2)';  K = T(:,3)';
end
wanted = W;  names = N;  kinds = K;
end

% element header at 0-based position p: group, element, value length, header length
function [g, e, len, hdr] = elemHeader(b, p, explicit)
g = double(b(p+1)) + 256*double(b(p+2));
e = double(b(p+3)) + 256*double(b(p+4));
if explicit && g ~= 65534                   % (FFFE,xxxx) item tags have no VR
    vr = char(b(p+5:p+6))';
    if any(strcmp(vr, {'OB','OW','OF','OD','OL','OV','SQ','UN','UT','UC','UR','SV','UV'}))
        if p + 12 > numel(b), len = 0; hdr = numel(b); return, end
        len = double(b(p+9)) + 256*double(b(p+10)) + 65536*double(b(p+11)) + 16777216*double(b(p+12));
        hdr = 12;
    else
        len = double(b(p+7)) + 256*double(b(p+8));
        hdr = 8;
    end
else
    len = double(b(p+5)) + 256*double(b(p+6)) + 65536*double(b(p+7)) + 16777216*double(b(p+8));
    hdr = 8;
end
end

% position after a sequence of undefined length (q: just after its element header)
function q = skipUndefined(b, q, explicit)
nb = numel(b);
while q + 8 <= nb
    g = double(b(q+1)) + 256*double(b(q+2));
    e = double(b(q+3)) + 256*double(b(q+4));
    len = double(b(q+5)) + 256*double(b(q+6)) + 65536*double(b(q+7)) + 16777216*double(b(q+8));
    if g ~= 65534, q = nb; return, end      % not a valid sequence
    if e == 57565                           % (FFFE,E0DD) sequence delimitation
        q = q + 8;  return
    end
    if e == 57344 && len == 4294967295      % item of undefined length
        q = skipItem(b, q + 8, explicit);
    else                                    % item of defined length
        q = q + 8 + len;
    end
end
q = nb;
end

% position after an item of undefined length (q: just after the item header)
function q = skipItem(b, q, explicit)
nb = numel(b);
while q + 8 <= nb
    [g, e, len, hdr] = elemHeader(b, q, explicit);
    if g == 65534 && e == 57357             % (FFFE,E00D) item delimitation
        q = q + 8;  return
    end
    if len == 4294967295
        q = skipUndefined(b, q + hdr, explicit);
    else
        q = q + hdr + len;
    end
end
q = nb;
end

function s = rawStr(r)
s = char(r(:))';
s = strtrim(s(s ~= 0));
end

function x = rawNum(r)                      % IS / DS values separated by '\'
x = str2double(regexp(rawStr(r), '\\', 'split'));
end
