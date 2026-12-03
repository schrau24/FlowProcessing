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
%     - Left/right arrow keys step through the time frames.
%   'Apply' calls data.onApply(result), 'Cancel' (or closing) calls data.onCancel().
%
%   data fields (see samplePlane / planeMask / planeFlow):
%     angio, MAG, v, seg, isSegLoaded, isTimeResolvedSeg, nframes, timeres (ms), pixdim,
%     planeWidth, center (1x3), T (1x3 plane normal), V2 (1x3 in-plane axis),
%     origFlow (1xnf, stored flow), origArea (1xnf, stored area),
%     onApply, onCancel : function handles (onApply gets the result struct)
%     previewFcn (optional): function handle called with the current result R (or [] on
%     cancel) so the caller can show the plane / contour in its own 3D view
%
%   The result has the fields of planeFlow (Xr, Yc, Zs, T, V2, V3, mask, area, flow, ...),
%   result.manualContour (true if any frame was edited by hand) and result.manualFrames.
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
tIdx = 1;
Rauto = [];                 % result of the plane with its automatic contours
R = [];                     % result shown (automatic and hand-edited contours)
nHandles = 12;              % number of handles of a new contour
nPer = 20;                  % curve samples per spline segment
Qt   = cell(1, nf);         % contour handles [column row] per frame; empty = automatic contour
Mman = cell(1, nf);         % masks of the hand-edited contours
drag = struct('active', false, 'ax', [], 'idx', 0, 'frame', 1);
hCurve = gobjects(0);       % curve / handle graphics in the four images
hPts   = gobjects(0);
hasPreview = isfield(data, 'previewFcn') && ~isempty(data.previewFcn);

% ---------------------------------------------------------------- figure
fig = uifigure('Name', sprintf('Update plane/contour - centerline point %d', ptIdx), ...
    'Position', [60 40 1280 800], 'CloseRequestFcn', @(~,~) finish(false), ...
    'KeyPressFcn', @(~, e) onKey(e), ...
    'WindowButtonMotionFcn', @(~,~) onMotion(), ...
    'WindowButtonUpFcn', @(~,~) onRelease());
gl = uigridlayout(fig, [3 1]);
gl.RowHeight = {'1x', '1x', 84};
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

gc = uigridlayout(gl, [2 1]);
gc.RowHeight = {30, 34};
gc.Padding = [8 4 8 4];

gt = uigridlayout(gc, [1 3]);
gt.ColumnWidth = {330, '1x', 90};  gt.Padding = [0 0 0 0];
uilabel(gt, 'Text', 'Time frame (or left/right arrow keys)', 'HorizontalAlignment', 'right');
if nf > 1
    sT = uislider(gt, 'Limits', [1 nf], 'Value', 1, 'MajorTicks', [], 'MinorTicks', []);
else
    sT = uislider(gt, 'Limits', [1 2], 'Value', 1, 'MajorTicks', [], 'MinorTicks', [], 'Enable', 'off');
end
sT.ValueChangingFcn = @(~, e) onTime(round(e.Value));
sT.ValueChangedFcn  = @(src, ~) onTime(round(src.Value));
lT = uilabel(gt, 'Text', sprintf('1 / %d', nf));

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

ctrl = struct('setBasis', @setBasis, 'close', @() finish(false), 'isOpen', @() isvalid(fig));
recompute();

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
        refocus();
    end

    function refocus()
        % arrow keys must reach the figure, not the slider that was used last
        try focus(fig); catch, end
    end

    function onTime(t)
        t = min(max(t, 1), nf);
        if t == tIdx, return, end
        tIdx = t;
        if abs(sT.Value - t) > 0.5, sT.Value = t; end
        drawTimeImages();
        drawFlow();
    end

    function onKey(e)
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
        if ~drag.active, return, end
        W = size(Rauto.mask, 1);
        cp = drag.ax.CurrentPoint(1, 1:2);
        Qt{drag.frame}(drag.idx, :) = min(max(cp, 1), W);
        updateOverlayData(drag.frame);
    end

    function onRelease()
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
        nMan = nnz(~cellfun(@isempty, Qt));
        if isempty(Qt{tIdx}), cs = 'automatic'; else, cs = 'hand-edited'; end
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
        if ok && ~isempty(R)
            res = R;
            res.accepted = true;
            res.manualContour = any(~cellfun(@isempty, Qt));
            res.manualFrames  = find(~cellfun(@isempty, Qt));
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
