function Vout = upsampleVelocityTime(V, F)
% upsampleVelocityTime  Periodic cubic upsampling of one velocity component in time.
%
%   Vout = upsampleVelocityTime(V, F)
%
%   V     nx x ny x nz x nt, one velocity component, one cardiac cycle
%   F     integer upsampling factor (1 = no upsampling)
%   Vout  nx x ny x nz x (nt*F + 1). Sample (f-1)*F + 1 is input frame f and
%         the last sample repeats frame 1, so the time axis is closed
%         (periodic): the cycle runs from sample 1 to sample nt*F + 1.
%
% The in-between samples use Catmull-Rom (cubic Hermite) interpolation along
% time with periodic wrap-around, so the result passes through the measured
% frames and is smooth (C1) also across the end of the cycle.

F = max(1, round(F));
if ~isfloat(V), V = single(V); end
[nx, ny, nz, nt] = size(V);

Vout = zeros(nx, ny, nz, nt*F + 1, 'like', V);
if F == 1
    Vout(:,:,:,1:nt) = V;
else
    Vm  = circshift(V,  1, 4);                  % frame f-1
    Vp  = circshift(V, -1, 4);                  % frame f+1
    Vpp = circshift(V, -2, 4);                  % frame f+2
    for j = 0:F-1
        s = j / F;
        w = 0.5 * [-s^3 + 2*s^2 - s, ...
                    3*s^3 - 5*s^2 + 2, ...
                   -3*s^3 + 4*s^2 + s, ...
                      s^3 - s^2];
        if j == 0
            Vout(:,:,:,1:F:nt*F) = V;           % exactly the measured frames
        else
            Vout(:,:,:,(1+j):F:nt*F) = w(1)*Vm + w(2)*V + w(3)*Vp + w(4)*Vpp;
        end
    end
end
Vout(:,:,:,end) = Vout(:,:,:,1);                % close the cycle
end
