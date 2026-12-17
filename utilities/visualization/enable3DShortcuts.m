function enable3DShortcuts(ax)
% enable3DShortcuts  The mouse shortcuts of the FlowProcessing 3D views on a stand-alone figure
%
%   enable3DShortcuts(ax)
%
%   left button drag                 rotate (same speed / direction as the 3D views in the app)
%   middle button or shift + left    pan (the scene follows the mouse)
%   mouse wheel                      zoom
%   double-click                     back to the view at the time this function was called
%
%   Replaces rotate3d(fig,'on') on a figure: it sets the figure's WindowButtonDownFcn,
%   WindowScrollWheelFcn and (during a drag) WindowButtonMotionFcn / WindowButtonUpFcn.
%   Call it after the view of the axes has been set up (that view is the 'reset' view).

fig = ancestor(ax, 'figure');
try rotate3d(fig, 'off'); catch, end
axis(ax, 'vis3d');                                  % no stretching of the axes while rotating

cam0 = struct('CameraPosition',  ax.CameraPosition, ...
              'CameraTarget',    ax.CameraTarget, ...
              'CameraUpVector',  ax.CameraUpVector, ...
              'CameraViewAngle', ax.CameraViewAngle);
st = struct('mode', '', 'last', [0 0], 't', tic);

fig.WindowButtonDownFcn  = @(~,~) press();
fig.WindowScrollWheelFcn = @(~,e) wheel(e);

    function tf = overAxes()
        cp  = fig.CurrentPoint;
        pos = getpixelposition(ax, true);           % [x y w h] relative to the figure
        tf  = cp(1) >= pos(1) && cp(1) <= pos(1)+pos(3) && cp(2) >= pos(2) && cp(2) <= pos(2)+pos(4);
    end

    function press()
        if ~isvalid(ax) || ~overAxes(), return, end
        switch fig.SelectionType
            case 'open'                                % double-click: reset the view
                set(ax, cam0);
                return
            case 'extend'                              % middle button or shift + left
                st.mode = 'pan';
            case 'normal'                              % left button
                st.mode = 'rotate';
            otherwise
                return
        end
        st.last = fig.CurrentPoint;
        st.t    = tic;
        fig.WindowButtonMotionFcn = @(~,~) move();
        fig.WindowButtonUpFcn     = @(~,~) release();
    end

    function move()
        if ~isvalid(ax), release(); return, end
        if toc(st.t) < 0.03, return, end            % throttle
        st.t = tic;
        cp = fig.CurrentPoint;
        d  = cp - st.last;
        st.last = cp;
        if all(d == 0), return, end
        switch st.mode
            case 'rotate'
                % drag right / up = the rotate right / up of the app views (0.4 deg per pixel)
                camorbit(ax, -0.4*d(1), -0.4*d(2), [1 1 0]);
            case 'pan'
                panCamera(d(1), d(2));
        end
    end

    function release()
        fig.WindowButtonMotionFcn = '';
        fig.WindowButtonUpFcn     = '';
        st.mode = '';
    end

    function wheel(e)
        if ~isvalid(ax) || ~overAxes(), return, end
        camzoom(ax, 1.1^(-e.VerticalScrollCount));
    end

    function panCamera(dxPix, dyPix)
        % move camera and target together so the scene follows the mouse
        pos = ax.CameraPosition;  tgt = ax.CameraTarget;  up = ax.CameraUpVector;
        v = tgt - pos;  dist = norm(v);
        if dist == 0, return, end
        v = v/dist;
        r = cross(v, up);  nr = norm(r);
        if nr == 0, return, end
        r = r/nr;  u = cross(r, v);
        px = getpixelposition(ax, true);
        s  = 2*dist*tand(ax.CameraViewAngle/2) / max(min(px(3:4)), 1);   % data units per pixel
        delta = -s*(dxPix*r + dyPix*u);
        ax.CameraUpVector = up;                     % set first: not to be recomputed while position/target change
        ax.CameraPosition = pos + delta;
        ax.CameraTarget   = tgt + delta;
    end
end
