function [Xr, Yc, Zs] = planeGrid(center, V2, V3, planeWidth)
% planeGrid  Sampling grid of one cross-sectional plane (same construction as params_timeResolved)
%
%   [Xr, Yc, Zs] = planeGrid(center, V2, V3, planeWidth)
%
%   center     : plane centre in voxel coordinates [row col slice] (a centerline point)
%   V2, V3     : in-plane unit vectors (1x3); the plane normal is cross(V2, V3)
%   planeWidth : half width of the plane in voxels (sampled planeInterpVals() times finer)
%
%   Xr, Yc, Zs : WxW arrays (W = 2*planeWidth*planeInterpVals()+1) with the row (dim 1), column (dim 2) and
%                slice (dim 3) coordinates of every plane pixel. The first index runs along
%                V2, the second along V3. Reshaped to 1xW^2 (column-major) they are the rows
%                of x_full/y_full/z_full of params_timeResolved (= app.contourCoords.x/y/z).

InterpVals = planeInterpVals();
Side = planeWidth * InterpVals;
offs = ((1:2*Side+1) - Side - 1) / InterpVals;      % offsets in voxels
[A, B] = ndgrid(offs, offs);                        % A along V2 (first index), B along V3

center = center(:)';  V2 = V2(:)';  V3 = V3(:)';
Xr = center(1) + V2(1)*A + V3(1)*B;
Yc = center(2) + V2(2)*A + V3(2)*B;
Zs = center(3) + V2(3)*A + V3(3)*B;
end
