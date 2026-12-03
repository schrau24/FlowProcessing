function Q = mask2handles(mask, n)
% mask2handles  Start handles (n points, evenly spaced) on the outline of a cross-section mask
%
%   Q = mask2handles(mask, n)
%
%   mask : WxW (values > 0.5 are inside). The longest outline is used. Q is n x 2 in plane
%   pixel coordinates [column row], to be used with bsplineCurve / handles2mask. If the mask
%   is empty a circle in the middle of the plane is returned, to draw a contour from scratch.

W = size(mask, 1);
Q = [];
try
    Mp = zeros(W + 2);
    Mp(2:end-1, 2:end-1) = double(mask) > 0.5;
    C = contourc(Mp, [0.5 0.5]);
    best = []; k = 1;
    while k < size(C, 2)
        m = C(2, k);
        if isempty(best) || m > size(best, 1)
            best = (C(:, k+1:k+m) - 1)';          % [column row], back to plane indices
        end
        k = k + m + 1;
    end
    if size(best, 1) >= 4
        d = [0; cumsum(sqrt(sum(diff(best).^2, 2)))];
        s = linspace(0, d(end), n + 1);  s = s(1:end-1);
        [d, iu] = unique(d);
        Q = [interp1(d, best(iu,1), s)', interp1(d, best(iu,2), s)'];
    end
catch
    Q = [];
end
if isempty(Q) || any(isnan(Q(:)))
    c = (W + 1) / 2;  rad = W / 8;
    a = 2*pi*(0:n-1)'/n;
    Q = [c + rad*cos(a), c + rad*sin(a)];
end
Q = min(max(Q, 1), W);
end
