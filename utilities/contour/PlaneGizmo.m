classdef PlaneGizmo < handle
    % PlaneGizmo  Interactive plane with two rotation rings in the Flow tab 3D view
    %
    %   g = PlaneGizmo(ax, center, T, V2, V3, half, onRelease)
    %
    %   Draws the cross-sectional plane at a centerline point (a semi-transparent square),
    %   its normal, its two in-plane axes and two rings, one around each in-plane axis. The
    %   user rotates the plane by dragging a ring (red: about the vertical in-plane axis V2 of
    %   the plane images, blue: about the horizontal axis V3). Dragging anywhere else is left
    %   to the caller (camera rotation).
    %
    %   ax        : the axes (View3D_2; plot space X = column, Y = row, Z = slice)
    %   center    : plane centre [row col slice] (voxels)
    %   T, V2, V3 : plane normal and in-plane unit vectors, [row col slice] components
    %   half      : half size of the plane in voxels (planeWidth)
    %   onRelease : function handle onRelease(T, V2, V3), called when a drag ends
    %
    %   The caller forwards the mouse: on button down  tf = g.beginDrag(fig)  (true if a ring
    %   was hit), on mouse motion  g.dragTo(fig),  on button up  g.endDrag().
    %   After the axes were cleared call g.redraw().

    properties (SetAccess = private)
        ax
        c           % plane centre in plot space [X Y Z] = [col row slice]
        Tp          % plane normal, plot space
        V2p         % in-plane axis 1 (vertical axis of the plane images), plot space
        V3p         % in-plane axis 2 (horizontal axis of the plane images), plot space
        half
        onRelease
        gfx  = struct()
        drag = struct('active', false)
    end

    properties (Access = private)
        nRing = 181
        limModes = {}       % axes limit modes before the limits were frozen
        colV2 = [0.85 0.15 0.15]
        colV3 = [0.1 0.4 0.9]
    end

    methods
        function obj = PlaneGizmo(ax, center, T, V2, V3, half, onRelease)
            obj.ax = ax;
            obj.c  = PlaneGizmo.toPlot(center);
            obj.Tp = PlaneGizmo.toPlot(T);
            obj.V2p = PlaneGizmo.toPlot(V2);
            obj.V3p = PlaneGizmo.toPlot(V3);
            obj.half = double(half);
            obj.onRelease = onRelease;
            obj.lockLimits();
            obj.draw();
        end

        function setBasis(obj, T, V2, V3)
            % new plane orientation ([row col slice] components)
            obj.Tp  = PlaneGizmo.toPlot(T);
            obj.V2p = PlaneGizmo.toPlot(V2);
            obj.V3p = PlaneGizmo.toPlot(V3);
            obj.updateGfx();
        end

        function redraw(obj)
            % recreate the graphics (e.g. after the axes were cleared)
            obj.deleteGfx();
            obj.draw();
        end

        function tf = beginDrag(obj, fig)
            % true if the mouse press is on one of the rings
            tf = false;
            if ~isvalid(obj.ax), return, end
            cp = obj.ax.CurrentPoint;
            o  = cp(1,:);
            d  = cp(2,:) - cp(1,:);
            d  = d / norm(d);
            best = inf;  bi = 0;  bj = 1;
            for i = 1:2
                [P, ~, ~] = obj.ring(i);
                rel  = P - o;
                dist = sqrt(sum((rel - (rel*d') .* d).^2, 2));
                [m, j] = min(dist);
                if m < best, best = m; bi = i; bj = j; end
            end
            if best > 0.25 * obj.half, return, end
            [~, k, e1] = obj.ring(bi);
            ts = linspace(0, 2*pi, obj.nRing);
            obj.drag = struct('active', true, 'k', k, 'e1', e1, 't0', ts(bj), 'delta', 0, ...
                'last', fig.CurrentPoint, 'T0', obj.Tp, 'V20', obj.V2p, 'V30', obj.V3p);
            tf = true;
        end

        function dragTo(obj, fig)
            if ~obj.drag.active, return, end
            cp  = fig.CurrentPoint;
            dpx = cp(1:2) - obj.drag.last(1:2);
            obj.drag.last = cp;

            % camera right / up vectors
            ax = obj.ax;
            vdir = ax.CameraTarget - ax.CameraPosition;  vdir = vdir / norm(vdir);
            up   = ax.CameraUpVector;
            right = cross(vdir, up);  right = right / norm(right);
            upv   = cross(right, vdir);

            % direction of the ring (increasing rotation angle) at the current position, on screen
            k = obj.drag.k;  e1 = obj.drag.e1;  e2 = cross(k, e1);
            t   = obj.drag.t0 + obj.drag.delta;
            tau = -sin(t)*e1 + cos(t)*e2;
            tau2 = [dot(tau, right), dot(tau, upv)];
            n2   = norm(tau2);

            % ring radius in screen pixels
            px   = getpixelposition(ax, true);
            dist = norm(ax.CameraPosition - ax.CameraTarget);
            s    = 2*dist*tand(ax.CameraViewAngle/2) / max(min(px(3:4)), 1);   % data units per pixel
            Rpx  = 1.5*obj.half / s;

            inc = dot(dpx, tau2 / max(n2, 0.3)) / Rpx;
            obj.drag.delta = obj.drag.delta + inc;

            % rotate the basis (as it was at the start of the drag) about the fixed ring axis
            a = obj.drag.delta;
            obj.Tp  = PlaneGizmo.rot(obj.drag.T0,  k, a);
            obj.V2p = PlaneGizmo.rot(obj.drag.V20, k, a);
            obj.V3p = PlaneGizmo.rot(obj.drag.V30, k, a);
            obj.updateGfx();
        end

        function endDrag(obj)
            if ~obj.drag.active, return, end
            moved = abs(obj.drag.delta) > 1e-6;
            obj.drag.active = false;
            if moved && ~isempty(obj.onRelease)
                T  = PlaneGizmo.toPlot(obj.Tp);     % the axis swap [2 1 3] is its own inverse
                V2 = PlaneGizmo.toPlot(obj.V2p);
                V3 = cross(T, V2);
                obj.onRelease(T, V2, V3);
            end
        end

        function delete(obj)
            obj.deleteGfx();
            obj.unlockLimits();
        end
    end

    methods (Access = private)
        function [P, k, e1] = ring(obj, i)
            % ring about the in-plane axis i (1: V2, 2: V3): points, axis and first ring vector
            if i == 1, k = obj.V2p; else, k = obj.V3p; end
            e1 = obj.Tp;
            e2 = cross(k, e1);
            t  = linspace(0, 2*pi, obj.nRing)';
            R  = 1.5 * obj.half;
            P  = obj.c + R * (cos(t)*e1 + sin(t)*e2);
        end

        function g = geom(obj)
            h = obj.half;  c = obj.c;
            a = obj.V2p;   b = obj.V3p;
            g.corners = c + h*[-a-b; a-b; a+b; -a+b; -a-b];
            g.axis2   = c + 1.5*h*[-a; a];
            g.axis3   = c + 1.5*h*[-b; b];
            g.normal  = c + h*[0 0 0; obj.Tp];
            g.ring2   = obj.ring(1);
            g.ring3   = obj.ring(2);
            g.lab2    = c + 1.7*h*a;
            g.lab3    = c + 1.7*h*b;
        end

        function draw(obj)
            ax = obj.ax;
            if isempty(ax) || ~isvalid(ax), return, end
            g = obj.geom();
            held = ishold(ax);  hold(ax, 'on');
            common = {'PickableParts', 'none', 'HitTest', 'off', 'Tag', 'planeGizmo', 'Clipping', 'off'};
            obj.gfx.plane = patch(ax, g.corners(1:4,1), g.corners(1:4,2), g.corners(1:4,3), [1 0.85 0.2], ...
                'FaceAlpha', 0.25, 'EdgeColor', [0.9 0.6 0], 'LineWidth', 1.5, common{:});
            obj.gfx.axis2 = plot3(ax, g.axis2(:,1), g.axis2(:,2), g.axis2(:,3), '-', 'Color', obj.colV2, 'LineWidth', 2, common{:});
            obj.gfx.axis3 = plot3(ax, g.axis3(:,1), g.axis3(:,2), g.axis3(:,3), '-', 'Color', obj.colV3, 'LineWidth', 2, common{:});
            obj.gfx.normal = plot3(ax, g.normal(:,1), g.normal(:,2), g.normal(:,3), '-^', 'Color', [0 0 0], ...
                'LineWidth', 2, 'MarkerSize', 6, 'MarkerIndices', 2, 'MarkerFaceColor', [0 0 0], common{:});
            obj.gfx.ring2 = plot3(ax, g.ring2(:,1), g.ring2(:,2), g.ring2(:,3), '-', 'Color', obj.colV2, 'LineWidth', 3, common{:});
            obj.gfx.ring3 = plot3(ax, g.ring3(:,1), g.ring3(:,2), g.ring3(:,3), '-', 'Color', obj.colV3, 'LineWidth', 3, common{:});
            obj.gfx.lab2 = text(ax, g.lab2(1), g.lab2(2), g.lab2(3), 'vertical axis', 'Color', obj.colV2, ...
                'FontWeight', 'bold', 'FontSize', 12, 'HorizontalAlignment', 'center', common{:});
            obj.gfx.lab3 = text(ax, g.lab3(1), g.lab3(2), g.lab3(3), 'horizontal axis', 'Color', obj.colV3, ...
                'FontWeight', 'bold', 'FontSize', 12, 'HorizontalAlignment', 'center', common{:});
            if ~held, hold(ax, 'off'); end
        end

        function updateGfx(obj)
            if ~isfield(obj.gfx, 'plane') || ~isvalid(obj.gfx.plane)
                obj.redraw();
                return
            end
            g = obj.geom();
            set(obj.gfx.plane, 'XData', g.corners(1:4,1), 'YData', g.corners(1:4,2), 'ZData', g.corners(1:4,3));
            set(obj.gfx.axis2, 'XData', g.axis2(:,1), 'YData', g.axis2(:,2), 'ZData', g.axis2(:,3));
            set(obj.gfx.axis3, 'XData', g.axis3(:,1), 'YData', g.axis3(:,2), 'ZData', g.axis3(:,3));
            set(obj.gfx.normal, 'XData', g.normal(:,1), 'YData', g.normal(:,2), 'ZData', g.normal(:,3));
            set(obj.gfx.ring2, 'XData', g.ring2(:,1), 'YData', g.ring2(:,2), 'ZData', g.ring2(:,3));
            set(obj.gfx.ring3, 'XData', g.ring3(:,1), 'YData', g.ring3(:,2), 'ZData', g.ring3(:,3));
            set(obj.gfx.lab2, 'Position', g.lab2);
            set(obj.gfx.lab3, 'Position', g.lab3);
            drawnow limitrate;
        end

        function lockLimits(obj)
            % keep the view as it is: the gizmo is larger than the vessel it sits on and must
            % not change the automatic axes limits (and with them the camera)
            ax = obj.ax;
            if isempty(ax) || ~isvalid(ax), return, end
            obj.limModes = {ax.XLimMode, ax.YLimMode, ax.ZLimMode};
            ax.XLimMode = 'manual';  ax.YLimMode = 'manual';  ax.ZLimMode = 'manual';
        end

        function unlockLimits(obj)
            ax = obj.ax;
            if isempty(ax) || ~isvalid(ax) || isempty(obj.limModes), return, end
            ax.XLimMode = obj.limModes{1};
            ax.YLimMode = obj.limModes{2};
            ax.ZLimMode = obj.limModes{3};
            obj.limModes = {};
        end

        function deleteGfx(obj)
            f = fieldnames(obj.gfx);
            for i = 1:numel(f)
                h = obj.gfx.(f{i});
                if ~isempty(h) && isvalid(h), delete(h); end
            end
            obj.gfx = struct();
        end
    end

    methods (Static, Access = private)
        function w = toPlot(v)
            % [row col slice] <-> plot space [col row slice] (the swap is its own inverse)
            v = double(v(:)');
            w = v([2 1 3]);
        end

        function w = rot(v, k, a)
            % rotate vector v by angle a about the unit axis k
            w = v*cos(a) + cross(k, v)*sin(a) + k*dot(k, v)*(1 - cos(a));
        end
    end
end
