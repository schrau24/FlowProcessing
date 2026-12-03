function P = samplePlane(data, Xr, Yc, Zs)
% samplePlane  Sample the 4D flow data on a plane (cubic interpolation, as in params_timeResolved)
%
%   P = samplePlane(data, Xr, Yc, Zs)
%
%   data : struct with fields angio (3D), MAG (4D: x y z time), v (5D: x y z 3 time),
%          seg (3D static or 4D time-resolved segmentation; may be empty when no
%          segmentation is loaded), isSegLoaded, isTimeResolvedSeg, nframes
%   Xr, Yc, Zs : plane coordinates from planeGrid (WxW)
%
%   P.angio  WxW        angio image
%   P.mag    WxWxnf     magnitude image per time frame
%   P.vx/vy/vz WxWxnf   the three velocity components (raw units of data.v)
%   P.seg    WxWxnf     interpolated time-resolved segmentation (only if isTimeResolvedSeg)
%   P.base   WxW        image used to find the vessel cross section when the segmentation is
%                       not time resolved: the interpolated segmentation if one is loaded,
%                       otherwise the angio image

nf = data.nframes;
sz = size(data.angio);  sz = sz(1:3);
W  = size(Xr, 1);

% only touch the part of the volumes that the plane passes through (much faster)
margin = 3;
r1 = cropRange(Xr, sz(1), margin);
r2 = cropRange(Yc, sz(2), margin);
r3 = cropRange(Zs, sz(3), margin);

P.angio = zeros(W, W);
P.mag   = zeros(W, W, nf);
P.vx    = zeros(W, W, nf);
P.vy    = zeros(W, W, nf);
P.vz    = zeros(W, W, nf);
P.seg   = zeros(W, W, nf);
P.base  = zeros(W, W);
if isempty(r1) || isempty(r2) || isempty(r3)
    return          % plane completely outside of the volume
end

samp = @(V) reshape(interp3(r2, r1, r3, double(V), Yc(:), Xr(:), Zs(:), 'cubic', 0), W, W);

P.angio = samp(data.angio(r1, r2, r3));
for j = 1:nf
    P.mag(:,:,j) = samp(data.MAG(r1, r2, r3, j));
    P.vx(:,:,j)  = samp(data.v(r1, r2, r3, 1, j));
    P.vy(:,:,j)  = samp(data.v(r1, r2, r3, 2, j));
    P.vz(:,:,j)  = samp(data.v(r1, r2, r3, 3, j));
end

if data.isTimeResolvedSeg
    for j = 1:nf
        P.seg(:,:,j) = samp(data.seg(r1, r2, r3, j));
    end
    P.base = P.seg(:,:,1);
elseif data.isSegLoaded
    P.base = samp(data.seg(r1, r2, r3));
else
    P.base = P.angio;
end
end

function r = cropRange(C, n, margin)
% index range of a volume dimension that covers the coordinates C (at least 4 samples for cubic)
lo = max(1, floor(min(C(:))) - margin);
hi = min(n, ceil(max(C(:))) + margin);
if hi < lo, r = []; return, end
while hi - lo + 1 < 4
    if lo > 1, lo = lo - 1; end
    if hi < n, hi = hi + 1; end
    if lo == 1 && hi == n, break, end
end
r = lo:hi;
end
