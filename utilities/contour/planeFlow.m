function R = planeFlow(data, center, T, V2, V3, maskOverride)
% planeFlow  Cross section, area, through-plane velocity and flow waveform on one plane
%
%   R = planeFlow(data, center, T, V2, V3)
%   R = planeFlow(data, center, T, V2, V3, maskOverride)
%
%   Single-plane version of params_timeResolved. With the stored normal T / V2 it
%   reproduces the stored result; with a rotated basis (planeBasis) it gives the flow
%   through the rotated plane. data: see samplePlane, plus pixdim and planeWidth.
%
%   R.Xr/Yc/Zs  WxW plane coordinates          R.T/V2/V3   plane basis
%   R.angio     WxW angio image                 R.mag       WxWxnf magnitude images
%   R.vT        WxWxnf through-plane velocity (cm/s, not masked)
%   R.mask      WxWxnf cross section            R.area      1xnf area (cm^2)
%   R.flow      1xnf flow (mL/s)                R.meanV     1xnf mean through-plane velocity (cm/s)

[Xr, Yc, Zs] = planeGrid(center, V2, V3, data.planeWidth);
P = samplePlane(data, Xr, Yc, Zs);
if nargin < 6, maskOverride = []; end
mask = planeMask(P, data, maskOverride);

vT = 0.1 * (P.vx*T(1) + P.vy*T(2) + P.vz*T(3));     % through-plane velocity, cm/s
[area, flow, meanV] = maskFlow(vT, mask, data);

R = struct('Xr',Xr, 'Yc',Yc, 'Zs',Zs, 'T',T, 'V2',V2, 'V3',V3, ...
    'angio',P.angio, 'mag',P.mag, 'vT',vT, 'mask',mask, 'area',area, ...
    'flow',flow, 'meanV',meanV);
end
