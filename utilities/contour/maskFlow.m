function [area, flow, meanV] = maskFlow(vT, mask, data)
% maskFlow  Area, mean through-plane velocity and flow of a cross-section mask
%
%   [area, flow, meanV] = maskFlow(vT, mask, data)
%
%   vT   : WxWxnf through-plane velocity (cm/s) on the plane
%   mask : WxWxnf cross section (values 0..1)
%   data : struct with pixdim, planeWidth, nframes
%
%   area (1xnf, cm^2), meanV (1xnf, cm/s) and flow = meanV.*area (mL/s) as in
%   params_timeResolved (mean over the non-zero pixels of mask.*vT).

nf = data.nframes;
r  = data.planeWidth;
InterpVals = planeInterpVals();

vox    = mean(data.pixdim) / 10;
pxArea = (vox * (2*r + 1) / (2*r*InterpVals + 1))^2;
area   = reshape(sum(sum(mask, 1), 2), 1, nf) * pxArea;

flow  = zeros(1, nf);
meanV = zeros(1, nf);
for j = 1:nf
    m = mask(:,:,j) .* vT(:,:,j);
    n = nnz(m);
    if n > 0
        meanV(j) = sum(m(:)) / n;
    end
    flow(j) = meanV(j) * area(j);
end
end
