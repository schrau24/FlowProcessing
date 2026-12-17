function ctrl = editPlaneContour(data, ptIdx)
% editPlaneContour  Dialog to inspect and adjust the cross-sectional plane at a centerline point
%
%   ctrl = editPlaneContour(data, ptIdx)
%
%   Opens a (non-modal) dialog with the angio image and vessel contour, the segmentation, and
%   the magnitude and through-plane velocity images (time frame slider) on the plane at
%   centerline point ptIdx, plus the flow waveform through the plane.
%     - The plane is rotated in the 3D view of the caller (see PlaneGizmo); the caller passes
%       the new orientation on with ctrl.setBasis(T, V2, V3). 'Reset plane' restores the
%       stored orientation.
%     - The contour can be edited per time frame with a closed B-spline: 'Edit contour' puts
%       handles on the contour of the current frame. Drag a handle in any of the four images,
%       double-click the curve to add a handle, right-click a handle to remove it. A frame
%       without hand-edited contour keeps its automatic contour. 'Copy to all frames' /
%       'Copy to next frame' copy the contour of this frame, 'Revert contour' / 'Revert all'
%       go back to the automatic contour.
%     - 'Delete contour' removes the contour of the current frame and asks how to draw a new
%       one: B-spline (default; click points around the vessel, double-click to finish, the
%       points become handles of the B-spline), Freehand (draw the outline) or Circle (drag
%       from the centre outwards). 'Draw new contour' does the same for a frame that has a
%       contour already. The new contour can be refined with its B-spline handles.
%     - Left/right arrow keys step through the time frames. The dialog opens at the peak
%       systolic frame (data.peakFrame).
%   'Apply' calls data.onApply(result), 'Cancel' (or closing) calls data.onCancel().
%
%   data fields (see samplePlane / planeMask / planeFlow):
%     angio, MAG, v, seg, isSegLoaded, isTimeResolvedSeg, nframes, timeres (ms), pixdim,
%     planeWidth, center (1x3), T (1x3 plane normal), V2 (1x3 in-plane axis),
%     origFlow (1xnf, stored flow), origArea (1xnf, stored area),
%     peakFrame (optional): time frame shown when the dialog opens (peak systole, default 1)
%     onApply, onCancel : function handles (onApply gets the result struct)
%     previewFcn (optional): function handle called with the current result R (or [] on
%     cancel) so the caller can show the plane / contour in its own 3D view
%
%   The result has the fields of planeFlow (Xr, Yc, Zs, T, V2, V3, mask, area, flow, ...),
%   result.manualContour (true if any frame was edited by hand) and result.manualFrames.
%
%   data.storedMask (WxWxnf) and data.editedFrames: the contour that was applied before. The frames
%   in editedFrames start with the stored (hand-edited) contour instead of the automatic one.
%   data.onSaveVessel (optional): called as onSaveVessel(name, R, info) by 'Save as vessel...'
%   (info: T, V2, center, time, source, angle of the plane). The vessel list of the Flow tab
%   exports to Excel.
%
%   ctrl.setBasis(T, V2, V3) : new plane orientation (this discards hand-edited contours)
%   ctrl.close()             : close without applying      ctrl.isOpen() : true while open

T0  = data.T(:)' / norm(data.T);
V20 = data.V2(:)' - dot(data.V2(:)', T0) * T0;
V20 = V20 / norm(V20);
V30 = cross(T0, V20);
Tc = T0;  V2c = V20;  V3c = V30;        % current plane orientation

nf  = data.nframes;
tms = (0:nf-1) * data.timeres;
tIdx = 1;                   % current time frame: starts at peak systole
if isfield(data, 'peakFrame') && ~isempty(data.peakFrame) && isfinite(data.peakFrame(1))
    tIdx = min(max(round(data.peakFrame(1)), 1), nf);
end
Rauto = [];                 % result of the plane with its automatic contours
R = [];                     % result shown (automatic and hand-edited contours)
nHandles = 12;              % number of handles of a new contour
nPer = 20;                  % curve samples per spline segment
Qt   = cell(1, nf);         % contour handles [column row] per frame; empty = automatic contour
Mman = cell(1, nf);         % masks of the hand-edited contours
drag = struct('active', false, 'ax', [], 'idx', 0, 'frame', 1);
hCurve = gobjects(0);       % curve / handle graphics in the four images
hPts   = gobjects(0);
drawSt = struct('active', false, 'tool', '', 'frame', 1, 'pts', zeros(0,2), 'down', false, ...
    'ax', [], 'radius', 0, 'h', gobjects(2,0));
hasPreview = isfield(data, 'previewFcn') && ~isempty(data.previewFcn);

% ---------------------------------------------------------------- figure
scr = get(groot, 'ScreenSize');
figW = min(1280, scr(3) - 60);
figH = min(820, scr(4) - 110);              % the buttons at the bottom must stay in view
fig = uifigure('Name', sprintf('Update plane/contour - centerline point %d', ptIdx), ...
    'Position', [30 max(40, scr(4) - figH - 70) figW figH], 'CloseRequestFcn', @(~,~) finish(false), ...
    'KeyPressFcn', @(~, e) onKey(e), ...
    'WindowButtonMotionFcn', @(~,~) onMotion(), ...
    'WindowButtonUpFcn', @(~,~) onRelease());
gl = uigridlayout(fig, [3 1]);
gl.RowHeight = {'1x', '1x', 122};
gl.Padding = [8 8 8 8];

g1 = uigridlayout(gl, [1 3]);  g1.Padding = [0 0 0 0];
g2 = uigridlayout(gl, [1 3]);  g2.Padding = [0 0 0 0];
axAng  = uiaxes(g1);
axSeg  = uiaxes(g1);
axFlow = uiaxes(g1);
axMag  = uiaxes(g2);
axVel  = uiaxes(g2);
txt    = uitextarea(g2, 'Editable', 'off', 'FontSize', 14);
imgAxes = [axAng, axSeg, axMag, axVel];

gc = uigridlayout(gl, [3 1]);
gc.RowHeight = {30, 32, 32};
gc.RowSpacing = 5;
gc.Padding = [8 4 8 4];

gt = uigridlayout(gc, [1 3]);
gt.ColumnWidth = {330, '1x', 90};  gt.Padding = [0 0 0 0];
uilabel(gt, 'Text', 'Time frame (or left/right arrow keys)', 'HorizontalAlignment', 'right');
if nf > 1
    sT = uislider(gt, 'Limits', [1 nf], 'Value', tIdx, 'MajorTicks', [], 'MinorTicks', []);
else
    sT = uislider(gt, 'Limits', [1 2], 'Value', 1, 'MajorTicks', [], 'MinorTicks', [], 'Enable', 'off');
end
sT.ValueChangingFcn = @(~, e) onTime(round(e.Value));
sT.ValueChangedFcn  = @(src, ~) onTime(round(src.Value));
lT = uilabel(gt, 'Text', sprintf('%d / %d', tIdx, nf));

gb = uigridlayout(gc, [1 9]);
gb.ColumnWidth = {110, 110, 120, 110, 140, 160, '1x', 100, 100};  gb.Padding = [0 0 0 0];
uibutton(gb, 'Text', 'Reset plane', 'Tooltip', 'Back to the stored plane orientation', ...
    'ButtonPushedFcn', @(~,~) resetPlane());
uibutton(gb, 'Text', 'Edit contour', ...
    'Tooltip', {'Edit the contour of this frame with a B-spline:', 'drag handles (in any image), double-click the curve to add a handle,', 'right-click a handle to remove it'}, ...
    'ButtonPushedFcn', @(~,~) editContour());
uibutton(gb, 'Text', 'Revert contour', 'Tooltip', 'Back to the automatic contour in this frame', ...
    'ButtonPushedFcn', @(~,~) revertFrame());
uibutton(gb, 'Text', 'Revert all', 'Tooltip', 'Back to the automatic contour in all frames', ...
    'ButtonPushedFcn', @(~,~) revertAll());
uibutton(gb, 'Text', 'Copy to all frames', 'Tooltip', 'Use the contour of this frame in all frames', ...
    'ButtonPushedFcn', @(~,~) copyToAll());
uibutton(gb, 'Text', 'Copy to next frame', 'Tooltip', 'Copy the contour to the next frame and go there', ...
    'ButtonPushedFcn', @(~,~) copyToNext());
uilabel(gb, 'Text', '');
uibutton(gb, 'Text', 'Apply', 'FontWeight', 'bold', 'BackgroundColor', [0.3 0.8 0.3], ...
    'ButtonPushedFcn', @(~,~) finish(true));
uibutton(gb, 'Text', 'Cancel', 'BackgroundColor', [0.9 0.4 0.4], ...
    'ButtonPushedFcn', @(~,~) finish(false));

gd = uigridlayout(gc, [1 4]);
gd.ColumnWidth = {130, 160, 150, '1x'};  gd.Padding = [0 0 0 0];
uibutton(gd, 'Text', 'Delete contour', 'FontColor', [0.7 0 0], ...
    'Tooltip', {'Remove the contour of this frame and draw a new one:', 'B-spline (default), freehand or circle'}, ...
    'ButtonPushedFcn', @(~,~) deleteContour());
uibutton(gd, 'Text', 'Draw new contour...', ...
    'Tooltip', 'Replace the contour of this frame by a new one (B-spline, freehand or circle)', ...
    'ButtonPushedFcn', @(~,~) drawNewContour());
uibutton(gd, 'Text', 'Save as vessel...', ...
    'Tooltip', {'Add this plane, contour and waveforms to the list of saved vessels (Flow tab: Vessels...).', ...
                'You choose the vessel name. Export to Excel is done from that list.'}, ...
    'ButtonPushedFcn', @(~,~) saveAsVessel());
uilabel(gd, 'Text', 'Draw new contours in any of the four images', 'FontAngle', 'italic');

ctrl = struct('setBasis', @setBasis, 'close', @() finish(false), 'isOpen', @() isvalid(fig), 'fig', fig);
recompute();
loadStoredContours();

% ---------------------------------------------------------------- nested functions
    function setBasis(T, V2, V3) %#ok<INUSD>
        % new plane orientation from the caller (V3 is recomputed to keep the basis orthonormal)
        if ~isvalid(fig), return, end
        T = T(:)' / norm(T);
        V2 = V2(:)' - dot(V2(:)', T) * T;
        V2 = V2 / norm(V2);
        Tc = T;  V2c = V2;  V3c = cross(T, V2);
        recompute();
    end

    function resetPlane()
        Tc = T0;  V2c = V20;  V3c = V30;
        recompute();
        loadStoredContours();       % the stored plane: its hand-edited contours are valid again
        refocus();
    end

    function refocus()
        % arrow keys must reach the figure, not the slider that was used last
        try focus(fig); catch, end
    end

    function onTime(t)
        t = min(max(t, 1), nf);
        if t == tIdx, return, end
        cancelDraw();
        tIdx = t;
        if abs(sT.Value - t) > 0.5, sT.Value = t; end
        drawTimeImages();
        drawFlow();
    end

    function onKey(e)
        if drawSt.active                         % drawing a contour: Enter = done, Esc = cancel
            switch e.Key
                case {'return', 'enter'}
                    finishDraw();
                case 'escape'
                    cancelDraw();
            end
            return
        end
        if nf < 2, return, end
        switch e.Key
            case 'rightarrow'
                t = tIdx + 1;  if t > nf, t = 1; end
            case 'leftarrow'
                t = tIdx - 1;  if t < 1, t = nf; end
            otherwise
                return
        end
        sT.Value = t;
        onTime(t);
    end

    function recompute()
        % new plane orientation: automatic contours again, hand-edited contours discarded
        setBusy(true);
        try
            Rauto = planeFlow(data, data.center, Tc, V2c, V3c);
            Qt = cell(1, nf);  Mman = cell(1, nf);
            R = Rauto;
            drawAll();
            notifyPreview();
        catch ME
            uialert(fig, ME.message, 'Plane calculation failed');
        end
        setBusy(false);
    end

    function loadStoredContours()
        % contours that were hand-edited and applied earlier: start from them (not from the automatic contour)
        if isempty(Rauto) || ~isfield(data, 'storedMask') || isempty(data.storedMask) ...
                || ~isfield(data, 'editedFrames') || isempty(data.editedFrames)
            return
        end
        W = size(Rauto.mask, 1);
        if size(data.storedMask, 1) ~= W || size(data.storedMask, 2) ~= W, return, end
        n = 0;
        for t = data.editedFrames(:)'
            if t >= 1 && t <= min(nf, size(data.storedMask, 3))
                Mman{t} = double(data.storedMask(:,:,t));
                n = n + 1;
            end
        end
        if n > 0, composeResult(); end
    end

    function saveAsVessel()
        % name the plane as it is now in the dialog (also before pressing Apply) and add it to the
        % list of saved vessels of the Flow tab
        if isempty(R), return, end
        cancelDraw();
        if ~isfield(data, 'onSaveVessel') || isempty(data.onSaveVessel), refocus(); return, end
        defName = sprintf('Point %d', ptIdx);
        a = inputdlg({'Vessel name:'}, 'Save as vessel', [1 50], {defName});
        if isempty(a), refocus(); return, end
        vname = strtrim(a{1});
        if isempty(vname), vname = defName; end
        isMan = cellfun(@(m) ~isempty(m) && any(m(:) > 0.5), Mman);
        src = repmat({'automatic'}, nf, 1);
        src(isMan) = {'hand-edited'};
        src(cellfun(@(m) ~isempty(m) && ~any(m(:) > 0.5), Mman)) = {'no contour'};
        info = struct('T', Tc, 'V2', V2c, 'center', data.center, 'time', tms(:)', 'source', {src}, ...
                      'angle', acosd(min(1, max(-1, dot(Tc, T0)))));
        try
            data.onSaveVessel(vname, R, info);
            uialert(fig, sprintf('Saved vessel "%s". Show it, go to it or export it to Excel from the Vessels... list below the 3D view of the Flow tab.', vname), ...
                'Saved', 'Icon', 'success');
        catch ME
            uialert(fig, ['Could not save the vessel: ' ME.message], 'Save as vessel failed');
        end
        refocus();
    end

    function setBusy(tf)
        try
            if tf, fig.Pointer = 'watch'; else, fig.Pointer = 'arrow'; end
        catch
        end
        drawnow;
    end

    function notifyPreview()
        if hasPreview
            try data.previewFcn(R); catch, end
        end
    end

    % ---------------- contour editing (per frame)
    function editContour()
        if isempty(Qt{tIdx})
            % start from the contour of this frame
            Qt{tIdx} = mask2handles(R.mask(:,:,tIdx), nHandles);
            commitFrame(tIdx);
        end
        refocus();
    end

    % ---------------- delete / draw a new contour in the current frame
    function deleteContour()
        W = size(Rauto.mask, 1);
        Qt{tIdx} = [];  Mman{tIdx} = zeros(W);     % no contour in this frame until a new one is drawn
        composeResult();
        drawNewContour();
    end

    function drawNewContour()
        % ask for the ROI tool, then draw the contour with the mouse in one of the four images
        % (see onDrawDown / onMotion / onRelease); the result becomes the contour of this frame
        % as B-spline handles, so it can be refined by dragging the handles
        cancelDraw();
        t = tIdx;
        try
            tool = uiconfirm(fig, sprintf(['Draw a new contour in frame %d, in any of the four images.\n\n' ...
                'B-spline: click points around the vessel; double-click or right-click to finish. The points become handles of a smooth closed curve.\n' ...
                'Freehand: press the mouse button and draw the outline.\n' ...
                'Circle: press at the centre and drag outwards.'], t), ...
                'New contour', 'Options', {'B-spline', 'Freehand', 'Circle', 'Cancel'}, ...
                'DefaultOption', 1, 'CancelOption', 4, 'Icon', 'question');
        catch
            return
        end
        if strcmp(tool, 'Cancel'), refocus(); return, end
        startDraw(tool, t);
    end

    function startDraw(tool, t)
        W = size(Rauto.mask, 1);
        drawSt = struct('active', true, 'tool', tool, 'frame', t, 'pts', zeros(0,2), 'down', false, ...
            'ax', [], 'radius', 0, 'h', gobjects(2,0));
        % overlays of the old contour would catch the clicks: remove them
        for k = 1:numel(hCurve)
            if isvalid(hCurve(k)), delete(hCurve(k)); end
        end
        for k = 1:numel(hPts)
            if isvalid(hPts(k)), delete(hPts(k)); end
        end
        hCurve = gobjects(0);  hPts = gobjects(0);
        for k = 1:numel(imgAxes)
            ax = imgAxes(k);
            ax.XLim = [0.5 W + 0.5];  ax.YLim = [0.5 W + 0.5];
            set(findall(ax, 'Type', 'contour'), 'PickableParts', 'none', 'HitTest', 'off');
            ax.ButtonDownFcn = @(~,~) onDrawDown(ax);
            set(findall(ax, 'Type', 'image'), 'ButtonDownFcn', @(~,~) onDrawDown(ax), 'PickableParts', 'visible');
        end
        switch tool
            case 'B-spline'
                msg = 'Click points around the vessel; double-click or right-click to finish (Esc = cancel)';
            case 'Freehand'
                msg = 'Press the mouse button and draw the outline (Esc = cancel)';
            otherwise
                msg = 'Press at the centre and drag outwards, or click the centre and then click the edge (Esc = cancel)';
        end
        title(axAng, msg, 'Color', [0.85 0.1 0.1], 'FontSize', 11);
        refocus();
    end

    function onDrawDown(ax)
        if ~drawSt.active, return, end
        cp = ax.CurrentPoint(1, 1:2);
        if drawSt.down && ~strcmp(drawSt.tool, 'B-spline')
            % second click of a click - move - click contour: this click ends it
            if strcmp(drawSt.tool, 'Circle')
                drawSt.radius = hypot(cp(1) - drawSt.pts(1,1), cp(2) - drawSt.pts(1,2));
            else
                drawSt.pts(end+1, :) = cp;
            end
            drawSt.down = false;
            finishDraw();
            return
        end
        switch drawSt.tool
            case 'B-spline'
                sel = fig.SelectionType;
                if strcmp(sel, 'alt') || strcmp(sel, 'open')       % right-click / double-click: finish
                    finishDraw();
                    return
                end
                drawSt.pts(end+1, :) = cp;
                updateDrawGraphics();
            case 'Freehand'
                drawSt.pts = cp;  drawSt.down = true;  drawSt.ax = ax;
                updateDrawGraphics();
            case 'Circle'
                drawSt.pts = cp;  drawSt.radius = 0;  drawSt.down = true;  drawSt.ax = ax;
                updateDrawGraphics();
        end
    end

    function updateDrawGraphics()
        % preview of the contour that is being drawn, in all four images
        if size(drawSt.h, 2) ~= numel(imgAxes) || ~all(isvalid(drawSt.h(:)))
            drawSt.h = gobjects(2, numel(imgAxes));
            for k = 1:numel(imgAxes)
                ax = imgAxes(k);
                hold(ax, 'on');
                drawSt.h(1,k) = plot(ax, NaN, NaN, '-', 'Color', [1 0.85 0], 'LineWidth', 1.5, ...
                    'PickableParts', 'none', 'HitTest', 'off');
                drawSt.h(2,k) = plot(ax, NaN, NaN, 'o', 'LineStyle', 'none', 'MarkerSize', 7, ...
                    'MarkerFaceColor', [1 0.85 0], 'MarkerEdgeColor', 'k', ...
                    'PickableParts', 'none', 'HitTest', 'off');
                hold(ax, 'off');
            end
        end
        P = drawSt.pts;
        switch drawSt.tool
            case 'Circle'
                a = linspace(0, 2*pi, 73);
                if drawSt.radius > 0
                    C = [P(1,1) + drawSt.radius*cos(a); P(1,2) + drawSt.radius*sin(a)]';
                else
                    C = [NaN NaN];
                end
                M = P(1,:);
            case 'Freehand'
                C = P;  M = zeros(0,2);
            otherwise
                if size(P, 1) >= 4
                    C = bsplineCurve(P, nPer);              % the curve through the points so far
                else
                    C = P;
                end
                M = P;
        end
        if isempty(C), C = [NaN NaN]; end
        if isempty(M), M = [NaN NaN]; end
        for k = 1:size(drawSt.h, 2)
            set(drawSt.h(1,k), 'XData', C(:,1), 'YData', C(:,2));
            set(drawSt.h(2,k), 'XData', M(:,1), 'YData', M(:,2));
        end
    end

    function finishDraw()
        % the drawing is done: turn it into handles and make it the contour of the frame
        if ~drawSt.active, return, end
        st = drawSt;
        endDraw();
        t = st.frame;
        W = size(Rauto.mask, 1);
        P = st.pts;
        Q = [];
        switch st.tool
            case 'B-spline'
                if size(P, 1) >= 3, Q = P; end
            case 'Freehand'
                if size(P, 1) >= 5
                    Mf = poly2mask(min(max(P(:,1), 1), W), min(max(P(:,2), 1), W), W, W);
                    if nnz(Mf) >= 4, Q = mask2handles(Mf, 24); end
                end
            case 'Circle'
                if st.radius >= 1.5
                    a = 2*pi*(0:15)'/16;
                    Q = [P(1,1) + st.radius*cos(a), P(1,2) + st.radius*sin(a)];
                end
        end
        if ~isempty(Q)
            Q = min(max(Q, 1), W);
            Q = Q([true; any(diff(Q) ~= 0, 2)], :);               % no repeated points
            if size(Q, 1) > 1 && all(Q(1,:) == Q(end,:)), Q(end,:) = []; end
            while size(Q, 1) < 4 && size(Q, 1) >= 2                % a closed B-spline needs a few handles
                Qn = [Q; Q(1,:)];
                [~, k] = max(sum(diff(Qn).^2, 2));
                Q = [Q(1:k,:); mean(Qn(k:k+1,:), 1); Q(k+1:end,:)];
            end
        end
        if size(Q, 1) >= 4
            Qt{t} = Q;
            commitFrame(t);                                        % also redraws the images
        else
            composeResult();                                       % nothing usable drawn: restore the images
        end
        refocus();
    end

    function cancelDraw()
        if ~drawSt.active, return, end
        endDraw();
        composeResult();                                           % redraws the images of the frame
        refocus();
    end

    function endDraw()
        drawSt.active = false;  drawSt.down = false;
        for k = 1:numel(drawSt.h)
            if isvalid(drawSt.h(k)), delete(drawSt.h(k)); end
        end
        drawSt.h = gobjects(2, 0);
    end

    function commitFrame(t)
        % mask of the edited contour of frame t -> area / flow
        Mman{t} = handles2mask(Qt{t}, size(Rauto.mask, 1));
        composeResult();
    end

    function composeResult()
        R = Rauto;
        for t = 1:nf
            if ~isempty(Mman{t}), R.mask(:,:,t) = Mman{t}; end
        end
        [R.area, R.flow, R.meanV] = maskFlow(R.vT, R.mask, data);
        drawTimeImages();
        drawFlow();
        notifyPreview();
    end

    function revertFrame()
        Qt{tIdx} = [];  Mman{tIdx} = [];
        composeResult();
        refocus();
    end

    function revertAll()
        Qt = cell(1, nf);  Mman = cell(1, nf);
        composeResult();
        refocus();
    end

    function copyToAll()
        if isempty(Qt{tIdx}), return, end
        for t = 1:nf
            Qt{t} = Qt{tIdx};  Mman{t} = Mman{tIdx};
        end
        composeResult();
        refocus();
    end

    function copyToNext()
        if isempty(Qt{tIdx}) || nf < 2, return, end
        t2 = tIdx + 1;  if t2 > nf, t2 = 1; end
        Qt{t2} = Qt{tIdx};  Mman{t2} = Mman{tIdx};
        sT.Value = t2;
        tIdx = t2;
        composeResult();            % also redraws the images of the new frame
        refocus();
    end

    function onHandleDown(ax)
        if isempty(Qt{tIdx}), return, end
        cp = ax.CurrentPoint(1, 1:2);
        Qf = Qt{tIdx};
        [dmin, i] = min(hypot(Qf(:,1) - cp(1), Qf(:,2) - cp(2))); %#ok<ASGLU>
        if strcmp(fig.SelectionType, 'alt')          % right-click: remove the handle
            if size(Qf, 1) > 4
                Qf(i,:) = [];
                Qt{tIdx} = Qf;
                commitFrame(tIdx);
            end
        else
            drag = struct('active', true, 'ax', ax, 'idx', i, 'frame', tIdx);
        end
    end

    function onCurveDown(ax)
        if isempty(Qt{tIdx}) || ~strcmp(fig.SelectionType, 'open'), return, end
        cp = ax.CurrentPoint(1, 1:2);                % double-click: add a handle on the curve
        Qf = Qt{tIdx};
        C = bsplineCurve(Qf, nPer);
        [dmin, k] = min(hypot(C(1:end-1,1) - cp(1), C(1:end-1,2) - cp(2))); %#ok<ASGLU>
        s = floor((k - 1) / nPer) + 1;               % segment between handle s and s+1
        Qt{tIdx} = [Qf(1:s,:); C(k,:); Qf(s+1:end,:)];
        commitFrame(tIdx);
    end

    function onMotion()
        if drawSt.active && drawSt.down
            cp = drawSt.ax.CurrentPoint(1, 1:2);
            if strcmp(drawSt.tool, 'Freehand')
                if hypot(cp(1) - drawSt.pts(end,1), cp(2) - drawSt.pts(end,2)) > 0.4
                    drawSt.pts(end+1, :) = cp;
                end
            else
                drawSt.radius = hypot(cp(1) - drawSt.pts(1,1), cp(2) - drawSt.pts(1,2));
            end
            updateDrawGraphics();
            return
        end
        if ~drag.active, return, end
        W = size(Rauto.mask, 1);
        cp = drag.ax.CurrentPoint(1, 1:2);
        Qt{drag.frame}(drag.idx, :) = min(max(cp, 1), W);
        updateOverlayData(drag.frame);
    end

    function onRelease()
        if drawSt.active && drawSt.down
            if (strcmp(drawSt.tool, 'Circle') && drawSt.radius >= 1.5) || ...
                    (strcmp(drawSt.tool, 'Freehand') && size(drawSt.pts, 1) >= 5)
                drawSt.down = false;
                finishDraw();
            else
                % no drag was registered: keep following the pointer, the next click ends the contour
                if strcmp(drawSt.tool, 'Circle')
                    title(axAng, 'Move the pointer to the edge of the vessel and click', 'Color', [0.85 0.1 0.1], 'FontSize', 11);
                else
                    title(axAng, 'Move the pointer along the outline and click to finish', 'Color', [0.85 0.1 0.1], 'FontSize', 11);
                end
            end
            return
        end
        if ~drag.active, return, end
        drag.active = false;
        commitFrame(drag.frame);
    end

    function updateOverlayData(t)
        Qf = Qt{t};
        C = bsplineCurve(Qf, nPer);
        for k = 1:numel(hCurve)
            if isvalid(hCurve(k)), set(hCurve(k), 'XData', C(:,1), 'YData', C(:,2)); end
            if isvalid(hPts(k)),   set(hPts(k),   'XData', Qf(:,1), 'YData', Qf(:,2)); end
        end
    end

    function drawEditOverlay(Qf)
        % B-spline curve and handles on top of the four images
        hCurve = gobjects(0);  hPts = gobjects(0);
        W = size(Rauto.mask, 1);
        C = bsplineCurve(Qf, nPer);
        for k = 1:numel(imgAxes)
            ax = imgAxes(k);
            hold(ax, 'on');
            hCurve(k) = plot(ax, C(:,1), C(:,2), '-', 'Color', [1 0.85 0], 'LineWidth', 1.5, ...
                'PickableParts', 'visible', 'ButtonDownFcn', @(~,~) onCurveDown(ax)); %#ok<AGROW>
            hPts(k) = plot(ax, Qf(:,1), Qf(:,2), 'o', 'LineStyle', 'none', 'MarkerSize', 8, ...
                'MarkerFaceColor', [1 0.85 0], 'MarkerEdgeColor', 'k', ...
                'PickableParts', 'visible', 'ButtonDownFcn', @(~,~) onHandleDown(ax)); %#ok<AGROW>
            hold(ax, 'off');
            ax.XLim = [0.5 W + 0.5];  ax.YLim = [0.5 W + 0.5];
        end
    end

    % ---------------- drawing
    function drawAll()
        drawTimeImages();
        drawFlow();
    end

    function drawTimeImages()
        W = size(R.mask, 1);
        M = R.mask(:,:,tIdx);
        showImage(axAng, R.angio, gray(256), [], 'Angio');
        xlabel(axAng, 'horizontal axis', 'Color', [0.1 0.4 0.9], 'FontWeight', 'bold');
        ylabel(axAng, 'vertical axis', 'Color', [0.85 0.15 0.15], 'FontWeight', 'bold');
        showImage(axSeg, M, gray(256), [0 1], 'Segmentation');
        showImage(axMag, R.mag(:,:,tIdx), gray(256), [0 max(R.mag(:)) + eps], 'Magnitude');

        vIn = R.vT .* R.mask;
        vmax = max(abs(vIn(:)));
        if isempty(vmax) || vmax == 0, vmax = 1; end
        showImage(axVel, R.vT(:,:,tIdx), jet(256), [-vmax vmax], 'Through-plane velocity (cm/s)');
        colorbar(axVel);

        hCurve = gobjects(0);  hPts = gobjects(0);
        if isempty(Qt{tIdx})
            for ax = imgAxes
                overlayContour(ax, M, W);
            end
        else
            drawEditOverlay(Qt{tIdx});
        end
        lT.Text = sprintf('%d / %d', tIdx, nf);
    end

    function drawFlow()
        cla(axFlow);
        hold(axFlow, 'on');
        plot(axFlow, tms, data.origFlow(:)', '--', 'Color', [0.55 0.55 0.55], 'LineWidth', 2);
        plot(axFlow, tms, R.flow, '-', 'Color', [0 0.45 0.74], 'LineWidth', 2.5);
        plot(axFlow, tms(tIdx), R.flow(tIdx), 'ko', 'MarkerFaceColor', 'w', 'MarkerSize', 8);
        hold(axFlow, 'off');
        xlabel(axFlow, 'Cardiac time (ms)');
        ylabel(axFlow, 'flow (mL/s)');
        legend(axFlow, {'stored', 'this plane'}, 'Location', 'best');
        if nf > 1, xlim(axFlow, [0 max(tms)]); end
        title(axFlow, 'Flow through the plane');

        totNew  = sum(R.flow) * data.timeres / 1000;
        totOrig = sum(data.origFlow) * data.timeres / 1000;
        nMan = nnz(~cellfun(@isempty, Mman));
        if ~isempty(Qt{tIdx})
            cs = 'hand-edited';
        elseif ~isempty(Mman{tIdx}) && any(Mman{tIdx}(:) > 0.5)
            cs = 'hand-edited (previously applied)';
        elseif ~isempty(Mman{tIdx})
            cs = 'deleted (no contour)';
        else
            cs = 'automatic';
        end
        txt.Value = { ...
            sprintf('Centerline point %d   (rotate the plane in the Flow tab 3D view)', ptIdx), ...
            sprintf('Plane normal: [%.3f  %.3f  %.3f]', Tc), ...
            sprintf('Angle to stored normal: %.1f deg', acosd(min(1, max(-1, dot(Tc, T0))))), ...
            sprintf('Contour in frame %d: %s   (hand-edited in %d of %d frames)', tIdx, cs, nMan, nf), ...
            '', ...
            sprintf('Area (frame %d):  %.2f cm^2   (stored %.2f)', tIdx, R.area(tIdx), data.origArea(tIdx)), ...
            sprintf('Total flow:      %.2f mL/cycle   (stored %.2f)', totNew, totOrig), ...
            sprintf('Peak flow:       %.1f mL/s   (stored %.1f)', max(R.flow), max(data.origFlow)), ...
            sprintf('Mean through-plane velocity (frame %d): %.1f cm/s', tIdx, R.meanV(tIdx)) };
    end

    function showImage(ax, I, cmap, clim, ttl)
        cla(ax, 'reset');
        imagesc(ax, I);
        colormap(ax, cmap);
        if ~isempty(clim) && clim(2) > clim(1), ax.CLim = clim; end
        axis(ax, 'image');
        ax.XTick = [];  ax.YTick = [];
        title(ax, ttl);
        % no built-in pan/zoom: dragging is used to move the contour handles
        try ax.Interactions = []; catch, end
        try ax.Toolbar.Visible = 'off'; catch, end
    end

    function overlayContour(ax, M, W)
        if ~(any(M(:) > 0.5) && any(M(:) <= 0.5)), return, end
        Mp = zeros(W + 2);
        Mp(2:end-1, 2:end-1) = double(M) > 0.5;
        hold(ax, 'on');
        contour(ax, 0:W+1, 0:W+1, Mp, [0.5 0.5], 'LineColor', [1 0.1 0.1], 'LineWidth', 1.5);
        hold(ax, 'off');
        ax.XLim = [0.5 W + 0.5];  ax.YLim = [0.5 W + 0.5];
    end

    function finish(ok)
        if ~isvalid(fig), return, end
        if drawSt.active, endDraw(); end
        if ok && ~isempty(R)
            % frames whose contour was deleted and not drawn again have no area / flow
            noContour = find(cellfun(@(m) ~isempty(m) && ~any(m(:) > 0.5), Mman));
            if ~isempty(noContour)
                ch = uiconfirm(fig, sprintf(['There is no contour in frame(s) %s: the area and flow of these frames ' ...
                    'will be zero.'], mat2str(noContour)), 'Missing contour', ...
                    'Options', {'Apply anyway', 'Go back'}, 'DefaultOption', 2, 'CancelOption', 2, 'Icon', 'warning');
                if strcmp(ch, 'Go back'), return, end
            end
            res = R;
            res.accepted = true;
            res.manualContour = any(~cellfun(@isempty, Mman));
            res.manualFrames  = find(~cellfun(@isempty, Mman));
            delete(fig);
            if isfield(data, 'onApply') && ~isempty(data.onApply), data.onApply(res); end
        else
            if hasPreview
                try data.previewFcn([]); catch, end
            end
            delete(fig);
            if isfield(data, 'onCancel') && ~isempty(data.onCancel), data.onCancel(); end
        end
    end
end