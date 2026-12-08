function idx = planeSeedPixels(maskRow, planeWidth, subsample)
% planeSeedPixels  Plane pixels at (about) the native voxel spacing inside a cross-section mask
%
%   idx = planeSeedPixels(maskRow, planeWidth, subsample)
%
%   maskRow    : 1xW^2 cross-section mask of one plane (one row of app.contours / contourCoords.seg,
%                column-major WxW as made by params_timeResolved)
%   planeWidth : half width of the plane in voxels (contourCoords.planeWidth)
%   subsample  : 1 = one pixel per voxel spacing, 2 = every second voxel spacing, ...
%
%   idx : 1xN linear indices into the row of plane pixels (contourCoords.x/y/z(ii,:)).
%
%   The planes are sampled planeInterpVals() times finer than the data. Taking every pixel
%   would show planeInterpVals()^2 samples per voxel, with values interpolated between the
%   measured ones. Here every planeInterpVals()*subsample-th pixel is taken in both plane
%   directions, counted from the centre pixel (the centerline point), so the points are about
%   one voxel apart for subsample = 1.

n    = planeInterpVals();
W    = round(sqrt(numel(maskRow)));
c    = (W + 1) / 2;                                % centre pixel (the centerline point)
step = n * max(1, round(subsample));

[I, J] = ndgrid(1:W, 1:W);
keep = reshape(maskRow, W, W) > 0.5 & mod(I - c, step) == 0 & mod(J - c, step) == 0;
idx  = find(keep(:))';
end
