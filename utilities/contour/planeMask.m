function [mask, area] = planeMask(P, data, maskOverride)
% planeMask  Vessel cross section (mask) and its area on a sampled plane
%
%   [mask, area] = planeMask(P, data)
%   [mask, area] = planeMask(P, data, maskOverride)
%
%   Follows params_timeResolved: a time-resolved segmentation is used as it is (per frame);
%   otherwise the cross section is found with 2-means clustering of P.base followed by
%   erosion / region growing / dilation (same steps and settings as in the flow calculation).
%   maskOverride (WxW or WxWxnf) replaces the automatic mask, e.g. a hand drawn contour.
%
%   mask : WxWxnf      area : 1xnf in cm^2  (data.pixdim, data.planeWidth, data.nframes)

W  = size(P.angio, 1);
nf = data.nframes;
r  = data.planeWidth;
InterpVals = planeInterpVals();

if nargin >= 3 && ~isempty(maskOverride)
    mask = double(maskOverride);
    if size(mask, 3) == 1, mask = repmat(mask, [1 1 nf]); end
elseif data.isTimeResolvedSeg
    mask = P.seg;
else
    mask = repmat(kmeansMask(P.base), [1 1 nf]);
end

vox    = mean(data.pixdim) / 10;
pxArea = (vox * (2*r + 1) / (2*r*InterpVals + 1))^2;
area   = reshape(sum(sum(mask, 1), 2), 1, nf) * pxArea;
end

function s = kmeansMask(img)
% cross section of the vessel in one plane image (as in params_timeResolved)
W = size(img, 1);
try
    clust = double(img(:));
    segment2 = zeros(W, W);
    % set edge point and central point as cluster starts
    startCtrs = [1; sub2ind(size(segment2), round(numel(segment2(:,1))/2), round(numel(segment2(1,:))/2))];
    [idx, ~] = kmeans(clust, 2, 'Start', startCtrs);       % kmeans to segment
    segment2(idx == 2) = 1;
    if segment2(round(numel(segment2(:,1))/2), round(numel(segment2(1,:))/2)) == 0
        segment2 = -1*segment2 + 1;
    end
    SE = strel('disk', 2);
    segment2 = imerode(segment2, SE);
    segment2 = regiongrowing(segment2, round(length(segment2)/2), round(length(segment2)/2));
    segment2 = imdilate(segment2, SE);
    s = double(segment2);
catch
    s = zeros(W, W);        % no cross section found in this plane
end
end
