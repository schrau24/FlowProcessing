function [cx, cy, cz] = maskOutline3D(mask, Xr, Yc, Zs)
% maskOutline3D  Outline of a plane mask as a 3D line, in the plot space of the Flow tab 3D view
%
%   [cx, cy, cz] = maskOutline3D(mask, Xr, Yc, Zs)
%
%   mask       : WxW cross section (values > 0.5 are inside)
%   Xr, Yc, Zs : WxW row, column and slice coordinates of the plane pixels (planeGrid)
%   cx, cy, cz : column vectors for plot3 (X = column, Y = row, Z = slice); separate closed
%                outlines are separated by NaN. Empty if the mask is empty.

cx = []; cy = []; cz = [];
try
    W  = size(mask, 1);
    Mp = zeros(W + 2);
    Mp(2:end-1, 2:end-1) = double(mask) > 0.5;      % pad so outlines close at the plane edge
    C = contourc(Mp, [0.5 0.5]);
    k = 1;
    while k < size(C, 2)
        n   = C(2, k);
        pts = C(:, k+1:k+n) - 1;                    % back to plane indices (column, row)
        pts = min(max(pts, 1), W);
        cx  = [cx; interp2(Yc, pts(1,:)', pts(2,:)', 'linear'); NaN]; %#ok<AGROW>
        cy  = [cy; interp2(Xr, pts(1,:)', pts(2,:)', 'linear'); NaN]; %#ok<AGROW>
        cz  = [cz; interp2(Zs, pts(1,:)', pts(2,:)', 'linear'); NaN]; %#ok<AGROW>
        k   = k + n + 1;
    end
catch
    cx = []; cy = []; cz = [];
end
end
