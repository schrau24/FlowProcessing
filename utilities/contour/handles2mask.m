function mask = handles2mask(Q, W)
% handles2mask  WxW mask of the area inside the closed B-spline through the handles Q
%
%   mask = handles2mask(Q, W)
%
%   Q : n x 2 handles [column row] in plane pixel coordinates, W : size of the plane image.

C = bsplineCurve(Q, 20);
mask = double(poly2mask(C(:,1), C(:,2), W, W));
end
