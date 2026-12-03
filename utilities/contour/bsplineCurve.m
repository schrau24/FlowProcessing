function C = bsplineCurve(Q, nPer)
% bsplineCurve  Closed uniform cubic B-spline through the points Q
%
%   C = bsplineCurve(Q, nPer)
%
%   Q    : n x 2 points (n >= 3) that the curve passes through (the handles of the contour)
%   nPer : number of curve samples per segment between two handles
%   C    : (n*nPer+1) x 2 points of the closed curve (the last point equals the first)
%
%   The B-spline control points are found from the condition that the curve passes
%   through Q at the knots, (P(i-1) + 4 P(i) + P(i+1))/6 = Q(i), so moving one handle
%   gives a smooth (C2-continuous) local change of the contour.

n = size(Q, 1);
I = eye(n);
A = (circshift(I, 1, 2) + 4*I + circshift(I, -1, 2)) / 6;
P = A \ Q;                                       % control points

t  = linspace(0, 1, nPer + 1);  t = t(1:end-1)';
b0 = (1 - t).^3 / 6;
b1 = (3*t.^3 - 6*t.^2 + 4) / 6;
b2 = (-3*t.^3 + 3*t.^2 + 3*t + 1) / 6;
b3 = t.^3 / 6;

C = zeros(n*nPer, 2);
for i = 1:n                                      % segment from Q(i) to Q(i+1)
    ip = mod(i - 2 + (0:3), n) + 1;              % control points i-1, i, i+1, i+2
    C((i-1)*nPer + (1:nPer), :) = b0*P(ip(1),:) + b1*P(ip(2),:) + b2*P(ip(3),:) + b3*P(ip(4),:);
end
C = [C; C(1,:)];
end
