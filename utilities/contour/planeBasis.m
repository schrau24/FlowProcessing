function [T, V2, V3] = planeBasis(T0, V20, angVert, angHoriz)
% planeBasis  Rotate the orthonormal plane basis (normal, in-plane axis 1, in-plane axis 2)
%
%   [T, V2, V3] = planeBasis(T0, V20, angVert, angHoriz)
%
%   T0, V20     : plane normal (vessel tangent) and in-plane axis 1 (the "V2" vector of
%                 params_timeResolved), 1x3 each
%   angVert     : rotation (degrees) about the in-plane axis V2 (the vertical axis of the
%                 plane images)
%   angHoriz    : rotation (degrees) about the in-plane axis V3 (the horizontal axis of the
%                 plane images), applied after the first rotation
%
%   The basis is rotated as a whole, so the in-plane axes stay continuous while the
%   angles change (the images do not flip). V3 = cross(T, V2), as in params_timeResolved.

T0  = T0(:)'  / norm(T0);
V20 = V20(:)' - dot(V20(:)', T0) * T0;      % make sure V2 is exactly perpendicular to T
V20 = V20 / norm(V20);
V30 = cross(T0, V20);

a1 = angVert*pi/180;
T  = rodrigues(T0,  V20, a1);
V3 = rodrigues(V30, V20, a1);
V2 = V20;

a2 = angHoriz*pi/180;
T  = rodrigues(T,  V3, a2);
V2 = rodrigues(V2, V3, a2);

% remove numerical drift
T  = T / norm(T);
V2 = V2 - dot(V2, T) * T;  V2 = V2 / norm(V2);
V3 = cross(T, V2);
end

function w = rodrigues(v, k, a)
% rotate vector v by angle a about the unit axis k
w = v*cos(a) + cross(k, v)*sin(a) + k*dot(k, v)*(1 - cos(a));
end
