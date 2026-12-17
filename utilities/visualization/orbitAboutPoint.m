function orbitAboutPoint(ax, dtheta, dphi, P)
% orbitAboutPoint  Rotate the camera of a 3D axes about the point P instead of about the camera target
%
%   orbitAboutPoint(ax, dtheta, dphi, P)
%
%   Same arguments as camorbit(ax, dtheta, dphi, 'camera'), plus the pivot P = [x y z] in data
%   coordinates. P stays at the same place on the screen while the scene turns around it.
%
%   The orbit about the target (camorbit) is a rotation R about the target t. A rotation about P
%   is the same rotation followed by the translation (I - R)(P - t) of camera position and
%   target, so R is read from the camera before and after camorbit.

t = ax.CameraTarget(:);
c = ax.CameraPosition(:);
u = ax.CameraUpVector(:);
camorbit(ax, dtheta, dphi, 'camera');
c1 = ax.CameraPosition(:);
t1 = ax.CameraTarget(:);
u1 = ax.CameraUpVector(:);

F0 = camFrame(c - t, u);
F1 = camFrame(c1 - t1, u1);
R  = F1 * F0';                          % rotation of the camera frame
d  = (eye(3) - R) * (double(P(:)) - t);
ax.CameraPosition = (c1 + d)';
ax.CameraTarget   = (t1 + d)';
end

function F = camFrame(v, u)
% orthonormal frame of a camera: view direction, right, up
f = v / norm(v);
r = cross(u, f);  r = r / norm(r);
up = cross(f, r);
F = [f r up];
end
