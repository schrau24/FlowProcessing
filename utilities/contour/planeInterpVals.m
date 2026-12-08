function n = planeInterpVals()
% planeInterpVals  Sampling factor of the cross-sectional planes
%
%   n = planeInterpVals()
%
%   The planes of the flow calculation (params_timeResolved), the plane editor
%   (planeGrid, planeMask, maskFlow, samplePlane) and the contour visualisation
%   are sampled n times finer than the 4D flow voxels: the spacing between plane
%   pixels is 1/n voxel and a plane of half width r voxels has (2*r*n+1)^2 pixels.
%   Change it here only; every place that needs the factor calls this function.

n = 3;
end
