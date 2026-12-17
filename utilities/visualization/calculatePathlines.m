function pathlinesOut = calculatePathlines(start_points, nframes, timeres_ms, pathlineInterp, minVel, maxVel, pathLenSec, releaseFrame, stepVox)
% calculatePathlines  Compute particle pathlines with a vectorised RK4 integrator.
%
% ALL active particles are advanced together: every Runge-Kutta stage is one
% vectorised call of the (4D) velocity interpolants for all particles, instead
% of one scalar ode45 call per particle and window. The step size is adaptive
% but global: h = stepVox * (smallest voxel size) / (fastest active particle),
% so no particle moves more than stepVox voxels per step (default 1).
%
% Output format is unchanged (dataStore{window,particle}.coords / .vel, ...).
%
% TIME: the velocity interpolants are PERIODIC in time. Frame f sits at
% (f-1)*dt and frame 1 is repeated at nframes*dt (= one RR interval), so a
% particle that is still alive after the last frame simply continues in the
% next cardiac cycle.
%
% INPUTS
%   start_points  N x 3 seed positions (mm)
%   pathLenSec    life time of every particle (s). May be longer than one
%                 cardiac cycle. [] = exactly one cycle.
%   releaseFrame  vector of cardiac frames at which a new set of N particles
%                 is released (default 1). Particle p = (j-1)*N + s is seed s
%                 released at releaseFrame(j).
%
% WINDOWS: windows are one frame long, or 1/F of a frame when the velocity
% interpolants were upsampled in time by the factor F (pathlineInterp.timeFactor):
% a time interpolation of F gives F times as many windows ("frames") of dt/F
% each. Window k starts at (min(releaseFrame) - 1)*F + k - 1 windows after the
% start of the cycle (wrapping around). A particle released at window w0 has its
% first trajectory piece in dataStore{w0, p}; its last piece may be shorter than
% a window when pathLenSec is not a multiple of the window length.
% releaseFrame is always in measured cardiac frames.
%
% Units: velocity interpolants are in mm/s (built from app.v), positions in mm,
%        minVel/maxVel are in cm/s (from visParams); stored .vel is in cm/s.
%
% Stopping: a particle stops when it leaves the segmentation mask (smoothed
% mask value < 0.5) or reaches the image volume boundary. The exit point is
% located by bisection on the last step (as the ODE event did), the particle
% ends on the inside of the wall and is not advanced any further.
%
% Optional 9th input: stepVox (voxels per step, default 1).

if nargin < 7 || isempty(pathLenSec) || ~isfinite(pathLenSec) || pathLenSec <= 0
    pathLenSec = [];
end
if nargin < 8 || isempty(releaseFrame)
    releaseFrame = 1;
end
if nargin < 9 || isempty(stepVox) || stepVox <= 0
    stepVox = 1;
end
rel = unique(min(max(round(double(releaseFrame(:)')), 1), nframes));

dtFrame = double(timeres_ms) / 1000;
F = 1;                               % temporal interpolation factor
if isfield(pathlineInterp, 'timeFactor') && ~isempty(pathlineInterp.timeFactor)
    F = max(1, round(pathlineInterp.timeFactor));
end
dt      = dtFrame / F;               % window length (s)
nSub    = nframes * F;               % windows per cardiac cycle
N       = size(start_points, 1);
T_cycle = nframes * dtFrame;

R    = numel(rel);                   % number of release times
relSub = (rel - 1) * F + 1;          % release frames -> window index within the cycle
rMin = relSub(1);                    % window 1 starts at this window of the cycle
if isempty(pathLenSec)
    lifeSec = T_cycle;               % one full cardiac cycle
else
    lifeSec = pathLenSec;            % may exceed one cycle
end
nLife   = max(1, ceil(lifeSec/dt - 1e-9));     % windows a particle lives in
relWin1 = relSub - rMin + 1;                   % first window of each release
nWin    = relWin1(end) + nLife - 1;            % windows needed in total

P      = N * R;                                % particles in total
seeds  = repmat(double(start_points), R, 1);
relWin = reshape(repmat(relWin1, N, 1), [], 1);  % release window of each particle

fU = pathlineInterp.U;  fV = pathlineInterp.V;  fW = pathlineInterp.W;
fM = pathlineInterp.mask;
bounds = pathlineInterp.bounds;

gv   = fM.GridVectors;
dmin = min([gv{1}(2)-gv{1}(1), gv{2}(2)-gv{2}(1), gv{3}(2)-gv{3}(1)]);
maxStep = stepVox * dmin;                   % largest distance a particle may move per step (mm)

dataStore = cell(nWin, P);
pos       = seeds;
state     = zeros(P, 1);                    % 0 = not released yet, 1 = flying, 2 = stopped

hWait = waitbar(0, 'Calculating pathlines...');

for k = 1:nWin

    % particles whose release window is this one start flying now
    state(state == 0 & relWin == k) = 1;

    % remaining life time of every particle at the start of this window
    remaining = lifeSec - (k - relWin) * dt;
    dur       = min(dt, remaining);         % time to track in this window
    flying    = find(state == 1 & dur > 1e-9);

    % Particles must still be inside the mask / volume at the window start
    if ~isempty(flying)
        okStart = insideMask(pos(flying,:), fM, bounds);
        state(flying(~okStart)) = 2;
        flying = flying(okStart);
    end

    if ~isempty(flying)
        % cycle time at the start of this window (exact multiple of dt)
        t0 = mod(rMin - 1 + k - 1, nSub) * dt;

        % particles in their last (partial) window have a shorter duration:
        % integrate each distinct duration as its own group
        dkey = round(dur(flying) * 1e9);
        for dk = unique(dkey(:))'
            gi   = flying(dkey == dk);
            tend = min(t0 + dur(gi(1)), T_cycle);

            [Pend, stopped, X2, Y2, Z2, TT] = integrateWindow( ...
                pos(gi,:), fU, fV, fW, fM, bounds, t0, tend, maxStep);
            pos(gi,:)         = Pend;
            state(gi(stopped)) = 2;

            nG   = numel(gi);
            nRec = size(TT, 2);
            valid = ~isnan(TT);

            % velocity magnitude at every recorded point: one vectorised call
            tc = min(max(TT(valid), 0), T_cycle);
            xs = X2(valid);  ys = Y2(valid);  zs = Z2(valid);
            mag = sqrt(double(fU(xs,ys,zs,tc)).^2 + double(fV(xs,ys,zs,tc)).^2 + ...
                       double(fW(xs,ys,zs,tc)).^2) / 10;          % mm/s -> cm/s
            mag(isnan(mag)) = 0;
            mag = min(max(mag, minVel), maxVel);
            M = NaN(nG, nRec);
            M(valid) = mag;

            for ii = find(any(valid,2))'
                v = valid(ii,:);
                if nnz(v) < 2, continue, end
                dataStore{k, gi(ii)}.coords = [X2(ii,v)', Y2(ii,v)', Z2(ii,v)'];
                dataStore{k, gi(ii)}.vel    = M(ii,v)';     % cm/s, ready for display
            end
        end
    end

    if ishandle(hWait)
        waitbar(k/nWin, hWait, sprintf('Calculating pathlines... (%d/%d)', k, nWin));
    end
end

if ishandle(hWait), close(hWait); end

pathlinesOut.dataStore    = dataStore;
pathlinesOut.time_steps   = (0:nWin)*dt;
pathlinesOut.window_order = floor(mod(rMin - 1 + (0:nWin-1), nSub) / F) + 1;   % measured cardiac frame at the start of each window
pathlinesOut.timeFactor   = F;
pathlinesOut.releaseFrame = rel;
pathlinesOut.nWindows     = nWin;
pathlinesOut.nSeeds       = N;
end

% =========================================================================
% LOCAL HELPER – integrate a group of particles from cycle time t0 to tend
% (one window). Returns the end positions, which particles left the mask /
% volume, and the recorded steps (n x nRec, NaN = not recorded).
% =========================================================================
function [pos, stopped, X2, Y2, Z2, TT] = integrateWindow(P0, fU, fV, fW, fM, bounds, t0, tend, maxStep)
    n   = size(P0, 1);
    pos = P0;
    stopped = false(n, 1);

    posList  = cell(1, 64);
    timeList = cell(1, 64);
    nRec = 1;
    posList{1}  = P0;
    timeList{1} = repmat(t0, n, 1);

    cur  = (1:n)';                               % particles still being integrated
    tcur = t0;
    hmin = (tend - t0) / 2000;                   % guards against vanishing steps

    while (tend - tcur) > 1e-12 && ~isempty(cur)
        Pc = pos(cur,:);
        k1 = velAt(fU, fV, fW, Pc, tcur);
        vmax = max(sqrt(sum(k1.^2, 2)));
        h  = min(tend - tcur, max(maxStep / max(vmax, eps), hmin));

        k2 = velAt(fU, fV, fW, Pc + (h/2)*k1, tcur + h/2);
        k3 = velAt(fU, fV, fW, Pc + (h/2)*k2, tcur + h/2);
        k4 = velAt(fU, fV, fW, Pc + h*k3,     tcur + h);
        Pn = Pc + (h/6) * (k1 + 2*k2 + 2*k3 + k4);

        tn = repmat(tcur + h, numel(cur), 1);

        % particles that left the mask / volume during this step: find the
        % exit point by bisection along the step
        inside = insideMask(Pn, fM, bounds);
        bad = find(~inside);
        if ~isempty(bad)
            lo  = zeros(numel(bad),1);
            hi  = ones(numel(bad),1);
            Pb  = Pc(bad,:);
            dPb = Pn(bad,:) - Pb;
            for it = 1:8
                mid = (lo + hi) / 2;
                ins = insideMask(Pb + mid.*dPb, fM, bounds);
                lo(ins)  = mid(ins);
                hi(~ins) = mid(~ins);
            end
            Pn(bad,:) = Pb + lo.*dPb;
            tn(bad)   = tcur + lo*h;
        end

        % record
        nRec = nRec + 1;
        if nRec > numel(posList)
            posList(end+1:2*end)  = cell(1, numel(posList)); %#ok<AGROW>
            timeList(end+1:2*end) = cell(1, numel(timeList)); %#ok<AGROW>
        end
        A = NaN(n,3);  A(cur,:) = Pn;
        T = NaN(n,1);  T(cur)   = tn;
        posList{nRec}  = A;
        timeList{nRec} = T;

        pos(cur,:) = Pn;
        tcur = tcur + h;

        if ~isempty(bad)
            stopped(cur(bad)) = true;            % stopped for good
            cur(bad) = [];
        end
    end

    posList  = posList(1:nRec);
    timeList = timeList(1:nRec);
    A  = cat(3, posList{:});                     % n x 3 x nRec
    TT = cat(2, timeList{:});                    % n x nRec
    X2 = reshape(A(:,1,:), n, nRec);
    Y2 = reshape(A(:,2,:), n, nRec);
    Z2 = reshape(A(:,3,:), n, nRec);
end

% =========================================================================
% LOCAL HELPER – velocity (mm/s) at the positions P (n x 3) at cycle time t
% =========================================================================
function V = velAt(fU, fV, fW, P, t)
    tt = repmat(t, size(P,1), 1);
    V  = [double(fU(P(:,1),P(:,2),P(:,3),tt)), ...
          double(fV(P(:,1),P(:,2),P(:,3),tt)), ...
          double(fW(P(:,1),P(:,2),P(:,3),tt))];
    V(isnan(V)) = 0;          % no velocity data -> particle does not move
end

% =========================================================================
% LOCAL HELPER – inside the image volume AND inside the (smoothed) mask?
% =========================================================================
function ok = insideMask(P, fM, bounds)
    m  = 1e-6;
    ok = P(:,1) > bounds(1,1)+m & P(:,1) < bounds(1,2)-m & ...
         P(:,2) > bounds(2,1)+m & P(:,2) < bounds(2,2)-m & ...
         P(:,3) > bounds(3,1)+m & P(:,3) < bounds(3,2)-m;
    if any(ok)
        mv = zeros(size(P,1), 1);
        mv(ok) = fM(P(ok,1), P(ok,2), P(ok,3));
        ok = ok & (mv >= 0.5);
    end
end