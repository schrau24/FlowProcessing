classdef FlowProcessing < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        FlowProcessingUIFigure          matlab.ui.Figure
        TabGroup                        matlab.ui.container.TabGroup
        LoadingandPreprocessingTab      matlab.ui.container.Tab
        CorrectionsPanel                matlab.ui.container.Panel
        DFW                             matlab.ui.control.Button
        VelocityUnwrapping              matlab.ui.control.Button
        ProcessingPanel                 matlab.ui.container.Panel
        MapsPushButton                  matlab.ui.control.Button
        FlowPushButton     matlab.ui.control.Button
        DVisualizationPanel             matlab.ui.container.Panel
        ManualsegmentationupdateButton  matlab.ui.control.Button
        mask10                          matlab.ui.control.CheckBox
        mask9                           matlab.ui.control.CheckBox
        mask8                           matlab.ui.control.CheckBox
        mask7                           matlab.ui.control.CheckBox
        mask6                           matlab.ui.control.CheckBox
        mask5                           matlab.ui.control.CheckBox
        mask4                           matlab.ui.control.CheckBox
        mask3                           matlab.ui.control.CheckBox
        mask2                           matlab.ui.control.CheckBox
        MaskLabel                       matlab.ui.control.Label
        mask1                           matlab.ui.control.CheckBox
        SegTimeframeSpinner             matlab.ui.control.Spinner
        TimeframeSpinner_4Label         matlab.ui.control.Label
        flipSegLabel                    matlab.ui.control.Label
        flipsegio                       matlab.ui.control.CheckBox
        flipseglr                       matlab.ui.control.CheckBox
        flipsegud                       matlab.ui.control.CheckBox
        ResetRotation                   matlab.ui.control.Button
        View3D                          matlab.ui.control.UIAxes
        CropPanel                       matlab.ui.container.Panel
        FinishedCroppingButton          matlab.ui.control.Button
        AdjustthresholdSlider           matlab.ui.control.Slider
        AdjustthresholdSliderLabel      matlab.ui.control.Label
        FramesToUseLabel                matlab.ui.control.Label
        FramesToUse                     matlab.ui.control.EditField
        CropButton_3                    matlab.ui.control.Button
        CropButton_2                    matlab.ui.control.Button
        CropButton                      matlab.ui.control.Button
        CropInfoTable                   matlab.ui.control.Table
        AxesZ                           matlab.ui.control.UIAxes
        AxesY                           matlab.ui.control.UIAxes
        AxesX                           matlab.ui.control.UIAxes
        LoadDataPanel                   matlab.ui.container.Panel
        AutoCropButton                  matlab.ui.control.Button
        ScanInfoTable                   matlab.ui.control.Table
        SegmentationDirectoryEditField  matlab.ui.control.EditField
        SegmentationDirectoryEditFieldLabel  matlab.ui.control.Label
        LoadSegmentationButton          matlab.ui.control.Button
        DataDirectoryEditField          matlab.ui.control.EditField
        DataDirectoryEditFieldLabel     matlab.ui.control.Label
        LoadDataButton                  matlab.ui.control.Button
        ViewDataButton                  matlab.ui.control.Button
        VelocityUnwrappingTab           matlab.ui.container.Tab
        Unwrap_manual_3                 matlab.ui.control.CheckBox
        Unwrap_manual_2                 matlab.ui.control.CheckBox
        Unwrap_manual_1                 matlab.ui.control.CheckBox
        LaplaceUnwrap                   matlab.ui.control.Button
        Unwrap_automatic                matlab.ui.control.Button
        SliceSpinner                    matlab.ui.control.Spinner
        SliceSpinner_Label              matlab.ui.control.Label
        TimeframeSpinner_3              matlab.ui.control.Spinner
        TimeframeSpinner_3Label         matlab.ui.control.Label
        Unwrap_3                        matlab.ui.control.UIAxes
        Unwrap_1                        matlab.ui.control.UIAxes
        Unwrap_2                        matlab.ui.control.UIAxes
        Maps                            matlab.ui.container.Tab
        QuickviewPanel                  matlab.ui.container.Panel
        AxialButton                     matlab.ui.control.Button
        SagittalButton                  matlab.ui.control.Button
        CoronalButton                   matlab.ui.control.Button
        flipvz                          matlab.ui.control.CheckBox
        flipvy                          matlab.ui.control.CheckBox
        flipvx                          matlab.ui.control.CheckBox
        MapType                         matlab.ui.control.DropDown
        MapTime                         matlab.ui.control.DropDown
        ResetRotation_2                 matlab.ui.control.Button
        CalculateMap                    matlab.ui.control.Button
        VisOptions                      matlab.ui.control.Button
        SaveAnimation                   matlab.ui.control.Button
        SaveRotatedAnimation            matlab.ui.control.Button
        PlayButton                      matlab.ui.control.Button
        PlayFPSSpinner                  matlab.ui.control.Spinner
        MapROIanalysis                  matlab.ui.control.Button
        MapVolumetricanalysis           matlab.ui.control.Button
        PeaksystoleEditField            matlab.ui.control.EditField
        PeaksystoleEditFieldLabel       matlab.ui.control.Label
        VisualizationGroup              matlab.ui.container.Panel
        VisTypeDropDown                 matlab.ui.control.DropDown
        isStreamsChanged                matlab.ui.control.CheckBox
        isPathlinesChanged              matlab.ui.control.CheckBox
        VisOptionsDropDown              matlab.ui.control.DropDown
        SliceSpinner_2                  matlab.ui.control.Spinner
        SliceSpinner_2Label             matlab.ui.control.Label
        TimeframeSpinner                matlab.ui.control.Spinner
        TimeframeSpinnerLabel           matlab.ui.control.Label
        VisualizationPlot               matlab.ui.control.UIAxes
        MapGroup                        matlab.ui.container.Panel
        MapPlot                         matlab.ui.control.UIAxes
        FlowandPulseWaveVelocityTab     matlab.ui.container.Tab
        PlaneWidth                      matlab.ui.control.EditField
        PlanewidthmmLabel               matlab.ui.control.Label
        findBestFit_checkbox            matlab.ui.control.CheckBox
        R2Display                       matlab.ui.control.EditField
        PWVDisplayTitle_2               matlab.ui.control.Label
        deleteBranch4                   matlab.ui.control.Button
        BranchDropDown_4                matlab.ui.control.DropDown
        Branch4Label                    matlab.ui.control.Label
        FlipBranch1_4                   matlab.ui.control.CheckBox
        BranchDropDown_3                matlab.ui.control.DropDown
        Branch3Label                    matlab.ui.control.Label
        FlipBranch1_3                   matlab.ui.control.CheckBox
        deleteBranch3                   matlab.ui.control.Button
        AddbranchButton                 matlab.ui.control.Button
        BranchDropDown_2                matlab.ui.control.DropDown
        Branch2Label                    matlab.ui.control.Label
        FlipBranch1_2                   matlab.ui.control.CheckBox
        deleteBranch2                   matlab.ui.control.Button
        BranchDropDown                  matlab.ui.control.DropDown
        BranchDropDownLabel             matlab.ui.control.Label
        FlipBranch1                     matlab.ui.control.CheckBox
        SaveName                        matlab.ui.control.DropDown
        SaveResultsCallback             matlab.ui.control.Button
        SavingTitle                     matlab.ui.control.Label
        PWVDisplay                      matlab.ui.control.EditField
        PWVDisplayTitle                 matlab.ui.control.Label
        PWVType                         matlab.ui.control.DropDown
        CalculatePWV                    matlab.ui.control.Button
        PlotWaveformsButton             matlab.ui.control.Button
        PWVPoints                       matlab.ui.control.EditField
        PWVPointsLabel                  matlab.ui.control.Label
        PWVPointsTitle                  matlab.ui.control.Label
        CheckcenterlinecalculateflowButton  matlab.ui.control.Button
        BranchNumberTitle               matlab.ui.control.Label
        SegmentationAndCenterline       matlab.ui.container.Panel
        ParameterDropDown               matlab.ui.control.DropDown
        VesselLabel                     matlab.ui.control.Label
        VesselDropDown                  matlab.ui.control.DropDown
        VesselsButton                   matlab.ui.control.Button
        ShowCenterlineCheckBox          matlab.ui.control.CheckBox
        ParameterLabel                  matlab.ui.control.Label
        DisplayDistanceCheckbox         matlab.ui.control.CheckBox
        Reset3DviewButton               matlab.ui.control.Button
        ResetFlowRotationButton         matlab.ui.control.Button
        UpdatePlaneButton               matlab.ui.control.Button
        ViewCurrentVectorsCheckBox      matlab.ui.control.CheckBox
        View3D_2                        matlab.ui.control.UIAxes
        PWVCalcDisplay                  matlab.ui.control.UIAxes
        WaveformsDisplay                matlab.ui.control.UIAxes
        ManageWorkspace                 matlab.ui.container.Tab
        ClearAppAndRestartButton        matlab.ui.control.Button
        RestoreAppStateButton           matlab.ui.control.Button
        SaveAppStateButton              matlab.ui.control.Button
    end

    % Properties that need to be accessible by companion apps (e.g. VisOptionsDialog)
    properties (Access = public)
        maskHandles;                % cell(1,10) of mask checkbox handles – set in startupFcn

        % Cached numeric vis parameters – written by VisOptionsDialog on every field change
        % so that FlowProcessing.m never calls str2double at render time.
        visParams = struct( ...
            'minVel',    0, ...
            'maxVel',    150, ...
            'minQuiver', 0, ...
            'maxQuiver', 100, ...
            'minMap',    0, ...
            'maxMap',    150);
    end

    properties (Access = private)
        VisOptionsApp;              % the VisOptions app with associated params
        directory;                  % the data directory
        segDirectory;               % the directory for dicoms from a pre-defined manual segmentation
        v;                          % the 5D velocity matrix (X x Y x Z x t x v)
        nframes;                    % the reconstrucated cardiac time frames
        res;                        % image dimensions in X, Y, and Z
        fov;                        % the acquired field of view, in cm
        pixdim;                     % resolution in X, Y, and Z, in mm
        ori;                        % orientation (1-axial, 2-sagittal, 3-coronal)
        timeres;                    % temporal resolution (per cardiac frame), in ms
        MAG;                        % the 4D magitude matrix (X x Y x Z x t)
        magWeightVel;               % the calculated magnitude weighted velocity
        angio;                      % a maximum intensity PCMRA
        vMean;                      % the mean velocity over time
        VENC;                       % velocity encoding, in mm/s
        segment;                    % the segmentation, updated throughout
        isSegmentationLoaded = 0;   % is the manual segmentation loaded?
        isTimeResolvedSeg = 0;      % is a time-resolved segmentation loaded?
        segNiftiInfo = [];          % niftiinfo of the loaded nifti segmentation (carried through to the export from the manual segmentation tool)
        segNiftiPerm = [1 2 3];     % permutation applied to the voxel axes of that nifti when it was loaded
        isCropped = 0;              % have we performed any cropping?
        mask;                       % the mask
        isRawDataCropped;           % have we cropped the raw data yet?
        aorta_seg;                  % the specific aorta segmentation

        branchList;                 % list of all unique branches following centerline extraction
        branchActual;               % chosen branch for PWV measurements
        area_val;                   % calculated area along branch
        flowPerHeartCycle_vol;      % resulting flow over the cardiac cycle in the aorta_seg voluem
        flowPulsatile_vol;          % pulsatile flow waveforms in the aorta_seg volume
        contours;                   % the output contours calculated over the centerline, may be time-resolved
        tangent_V;                  % in-plane perpendicular vector (V2) from params_timeResolved
        vesselTangent = [];         % true vessel tangent = plane normal, from fitCenterlineSpline
        contourCoords = struct();   % x_full/y_full/z_full plane coords from params_timeResolved

        h1;                         % handle for first unwrap imagesc
        h2;                         % handle for second unwrap imagesc
        h3;                         % handle for third unwrap imagesc
        cbar_unwrap;                % handle for unwrap colorbar

        hpatch1;                    % initial 3D patch for 3D vis
        patchMasks = cell(1,10);    % segmentation 3D patch handles (replaces patchMask1..10)

        rotAngles;                  % rotation angles used for viewing, can be changed by viewer

        % --- isosurface geometry caches (dirty-flag pattern) ------------
        segIsoFV        = [];       % cached isosurface for app.segment (main seg)
        segIsoFV_dirty  = true;     % set true whenever app.segment changes
        segIsoFV_coords = [];       % cached [xx,yy,zz] meshgrid struct for main seg
        visSegIsoFV       = [];     % cached isosurface for currSeg (vis tab)
        visSegIsoFV_dirty = true;

        isAnimating = false;    	% true during SaveRotatedAnimation – suppresses axis tight
        isPlaying = false;          % true while the Play button loop is running
        playTimes = [0 0];          % seconds spent in map / vis updates during playback
        playToggleTic = [];         % tic of the last play/pause toggle (debounce button + spacebar)
        pathlineRender = [];        % cached window-ordered pathline arrays (X,Y,Z,C,offset) for fast display
        visPlaneKey = [];           % cache key of the contour planes currently drawn in the vis viewer
        captureFigs = struct('vis',[],'map',[]);   % hidden figures used for the fast GIF capture
        captureFastOK = true;       % false once the fast capture failed (falls back to getframe)
        mapCache = [];              % cached map volume (see getMapVolume)

        usedBranches;               % a list that is built up to determine which branches to perform flow measurements on
        FullBranchDistance;         % the full distance vector (in mm)

        vectorPatch;                % the patch used and updated for vectors
        streamsOut = [];            % struct holding calculated streamlines
        streamPatch;                % the patch used and updated for streamlines
        pathlinesOut = [];          % struct holding calculated pathlines (dataStore + time_steps)
        pathlinePatch;              % surface handles for pathline rendering (nParticles × 1)
        pathlineInterp = [];        % cached 4D griddedInterpolant structs (expensive – reuse)
        sliceImg;                   % handle for background slice in 'slicewise'
        vis3Dsurface;               % the patch used for visualization plot
        is3DChanged = 1;            % to check if 3D segment has changed
        vis3DSegsurface;            % the segmentation patch used for visualization plot
        is3DSegChanged = 1;         % to check if loaded 3D segmentation has changed
        cbar_vis;                   % handle for visualization colorbar

        R2;                         % the r-squared value of the fit for cross-correlation or wavelet PWV measurement
        time_peak;                  % the determined peak systolic phase
        WSS_matrix;                 % calculated WSS matrix
        F_matrix;                   % faces for 3D vis
        V_matrix;                   % vertices for 3D vis
        rotAngles2;                 % rotation angles used for viewing maps, can be changed by viewer
        isWSScalculated = 0;        % is WSS calculated

        % Orientation axis widget handles (cell arrays, one per 3D axes)
        % Each cell: {hX, hY, hZ, tX, tY, tZ} — three lines + three text labels
        oriAxis_View3D    = {};
        oriAxis_VisPlt    = {};

        % Flow-tab 3D view: click-to-highlight and user rotate/zoom
        flowViewUserSet = false;    % true once the user has used rotate/zoom; camera is then kept across redraws
        flowPickIdx     = [];       % centerline index (row of branchActual) currently highlighted
        planeGizmo      = [];       % PlaneGizmo (rotate the plane in the flow-tab 3D view) while editing a plane
        planeEditor     = [];       % controller of the plane/contour dialog (editPlaneContour)
        % vessels saved from the contour dialog ('Save as vessel...'). Each keeps its own location, plane,
        % contour and waveforms, so they survive a new flow calculation (idx = centerline point on the
        % current centerline, NaN if the vessel is not on it)
        savedVessels    = struct('name', {}, 'idx', {}, 'center', {}, 'T', {}, 'V2', {}, 'time', {}, ...
                                 'flow', {}, 'meanV', {}, 'area', {}, 'mask', {}, 'Xr', {}, 'Yc', {}, 'Zs', {}, ...
                                 'source', {}, 'angle', {}, 'show', {}, 'color', {});
        visSourcesDirty = false;    % saved vessels used as sources changed while the Maps tab was not shown
        vesselsWin      = [];       % controller of the 'Saved vessels' window (vesselsWindow)
        planeEdits      = {};       % per centerline point: time frames with a hand-edited contour (applied in editPlaneContour)
        flowPreviewR    = [];       % plane being edited (result of planeFlow) while the plane dialog is open
        flowDrag        = struct('start',[0 0],'last',[0 0],'moved',false,'cp',zeros(2,3));  % state of a mouse press on the flow-tab 3D view
        mapZoom         = 1;        % cumulative zoom factor shared by VisualizationPlot and MapPlot
        camDrag         = struct('key','','last',[0 0],'dirty',false,'t',[]);  % state of a drag-rotate on View3D / VisualizationPlot
        % Pan (middle mouse button, or shift + left button): camera shift in camera
        % coordinates [right up] in data units, kept across redraws that reset the camera
        mapPan          = struct('vis',[0 0],'map',[0 0]);   % VisualizationPlot / MapPlot (Maps tab)
        view3DPan       = [0 0];    % View3D (Loading tab)
        panState        = struct('key','','axs',[],'last',[0 0],'t',[]);  % state of a pan drag
    end

    methods (Access = public)

        % -----------------------------------------------------------------
        % ORIENTATION LABEL HELPER
        % Place anatomical direction labels at the ends of each 3D axis.
        %
        % Native-orientation display convention (view([0 0 -1])):
        %   MATLAB plot-X = array dim2 (columns) = ori.vylabel direction
        %   MATLAB plot-Y = array dim1 (rows)    = ori.vxlabel direction
        %   MATLAB plot-Z = array dim3 (slices)  = ori.vzlabel direction
        %
        % The labels are derived directly from the loader-supplied ori struct
        % so they are correct for every scanner type and orientation without
        % any coordinate transformation.
        % -----------------------------------------------------------------
        % -----------------------------------------------------------------
        % ORIENTATION AXIS WIDGET
        % Draws three orthogonal labelled axes in the upper-left corner of
        % the given 3D axes. Returns handles so rotate() can be called on
        % them in lock-step with the main data patches.
        %
        % Placement: the widget origin is fixed at the upper-left corner of
        % the current data bounding box (in data coordinates).  The arms
        % are scaled to ~15% of the smallest FOV dimension.
        %
        % Axis → anatomical direction mapping for the native view([0 0 -1]):
        %   plot-X = array dim2 (cols)   = ori.vylabel
        %   plot-Y = array dim1 (rows)   = ori.vxlabel
        %   plot-Z = array dim3 (slices) = ori.vzlabel
        % -----------------------------------------------------------------
        function handles = drawOriAxis(app, ax)
            % drawOriAxis  Create (or recreate) the orientation axis widget.
            % Each arm shows a single letter at its tip: the first letter of
            % the axis label, which corresponds to the positive index direction
            % (e.g. 'F-H' → arm points toward Foot, label = 'F').

            delete(findobj(ax, 'Tag', 'ori_axis_widget'));

            if ~isfield(app.ori, 'vxlabel')
                handles = struct(); return;
            end

            xl = xlim(ax); yl = ylim(ax); zl = zlim(ax);
            armLen = 0.1 * min([diff(xl), diff(yl), diff(zl)]);
            if armLen <= 0, armLen = 10; end

            % Widget origin: upper-left corner
            ox = xl(1) + diff(xl)*0.05;     if ox<1; ox = 1; end
            oy = yl(1) - diff(yl)*0.05;     if oy<1; oy = 1; end
            oz = zl(1);                     if oz<1; oz = 1; end

            % Tip letter = last character = direction of increasing array index
            % Convention: 'F-H' means low-index=Foot, high-index=Head → tip='H'
            tipX = app.ori.vylabel(end);   % dim2 (cols, plot-X)
            tipY = app.ori.vxlabel(end);   % dim1 (rows, plot-Y)
            tipZ = app.ori.vzlabel(end);   % dim3 (slices, plot-Z)

            hold(ax, 'on');

            hX = line(ax, [ox, ox+armLen], [oy, oy], [oz, oz], ...
                'Color',[0.9 0.2 0.2], 'LineWidth',2, 'Tag','ori_axis_widget');
            tX = text(ax, ox+armLen*1.3, oy, oz, tipX, ...
                'Color',[0.9 0.2 0.2], 'FontSize',11, 'FontWeight','bold', ...
                'HorizontalAlignment','center','VerticalAlignment','middle', ...
                'Tag','ori_axis_widget', 'PickableParts','none');

            hY = line(ax, [ox, ox], [oy, oy+armLen], [oz, oz], ...
                'Color',[0.2 0.75 0.2], 'LineWidth',2, 'Tag','ori_axis_widget');
            tY = text(ax, ox, oy+armLen*1.3, oz, tipY, ...
                'Color',[0.2 0.75 0.2], 'FontSize',11, 'FontWeight','bold', ...
                'HorizontalAlignment','center','VerticalAlignment','middle', ...
                'Tag','ori_axis_widget', 'PickableParts','none');

            hZ = line(ax, [ox, ox], [oy, oy], [oz, oz+armLen], ...
                'Color',[0.2 0.4 0.9], 'LineWidth',2, 'Tag','ori_axis_widget');
            tZ = text(ax, ox, oy, oz+armLen*1.3, tipZ, ...
                'Color',[0.2 0.4 0.9], 'FontSize',11, 'FontWeight','bold', ...
                'HorizontalAlignment','center','VerticalAlignment','middle', ...
                'Tag','ori_axis_widget', 'PickableParts','none');

            hold(ax, 'off');

            handles = struct('hX',hX,'hY',hY,'hZ',hZ,'tX',tX,'tY',tY,'tZ',tZ);
        end

        function rotateOriAxis(~, handles, axis_vec, angle_deg)
            % rotateOriAxis  Apply the same rotate() call to the widget that was
            % applied to the data patches, so the widget stays in sync.
            if isempty(handles) || ~isfield(handles,'hX'), return; end
            objs = [handles.hX, handles.hY, handles.hZ, ...
                handles.tX, handles.tY, handles.tZ];
            valid = objs(isvalid(objs));
            if ~isempty(valid)
                rotate(valid, axis_vec, angle_deg);
            end
        end

        % -----------------------------------------------------------------
        % HELPER: return the active combined segmentation for a given frame.
        % Replaces the 12+ duplicated currSeg construction blocks.
        % -----------------------------------------------------------------
        % cardiac frame (1..nframes) belonging to the timeframe spinner. The
        % spinner can run past nframes while multi-cycle pathlines are shown.
        % With time-interpolated pathlines (factor F) the spinner has F steps
        % per measured frame. t defaults to the spinner value.
        function tc = cardiacFrame(app, t)
            if nargin < 2, t = app.TimeframeSpinner.Value; end
            F = app.pathlineTimeFactor();
            tc = mod(floor((t - 1)/F), app.nframes) + 1;
        end

        % temporal interpolation factor of the pathlines that are shown (1 = none)
        function F = pathlineTimeFactor(app)
            F = 1;
            if strcmp(app.VisTypeDropDown.Value,'Pathlines') && ~isempty(app.pathlinesOut) ...
                    && isfield(app.pathlinesOut,'timeFactor')
                F = max(1, app.pathlinesOut.timeFactor);
            end
        end

        % set the upper limit of the timeframe spinner (keeps Value valid)
        function setTimeframeMax(app, nMax)
            if app.TimeframeSpinner.Limits(2) == nMax, return, end
            if app.TimeframeSpinner.Value > nMax
                app.TimeframeSpinner.Value = nMax;
            end
            app.TimeframeSpinner.Limits = [1 nMax];
        end

        function currSeg = getCurrentSeg(app, t)
            if app.isSegmentationLoaded
                if app.isTimeResolvedSeg
                    currSeg = logical(app.aorta_seg(:,:,:,t));
                else
                    activeIdx = app.getActiveMaskIndices();
                    if isempty(activeIdx)
                        currSeg = false(size(app.aorta_seg,1), size(app.aorta_seg,2), size(app.aorta_seg,3));
                    else
                        currSeg = any(app.aorta_seg(:,:,:,activeIdx), 4);
                    end
                end
            else
                currSeg = logical(app.segment);
            end
        end

        % -----------------------------------------------------------------
        % HELPER: return indices of currently checked mask checkboxes.
        % -----------------------------------------------------------------
        function idx = getActiveMaskIndices(app)
            if isempty(app.maskHandles)
                idx = [];
                return
            end
            idx = find(cellfun(@(h) h.Value, app.maskHandles));
        end

        function View3DSegmentation(app)

            cla(app.View3D);

            c = prism(size(app.aorta_seg,4));
            if (app.isSegmentationLoaded)
                if app.isTimeResolvedSeg
                    if app.maskHandles{1}.Value
                        aa = smooth3(app.aorta_seg(:,:,:,app.SegTimeframeSpinner.Value));
                        hold(app.View3D,'on')
                        app.patchMasks{1} = patch(app.View3D, isosurface(aa,.5), ...
                            'FaceColor',c(1,:),'EdgeColor','none','FaceAlpha',0.5);
                        reducepatch(app.patchMasks{1}, 0.6);
                    end
                else
                    for ii = 1:size(app.aorta_seg, 4)
                        if app.maskHandles{ii}.Value
                            aa = smooth3(app.aorta_seg(:,:,:,ii));
                            hold(app.View3D,'on')
                            app.patchMasks{ii} = patch(app.View3D, isosurface(aa,.5), ...
                                'FaceColor',c(ii,:),'EdgeColor','none','FaceAlpha',0.5);
                            reducepatch(app.patchMasks{ii}, 0.6);
                        end
                    end
                end
            else
                ss = smooth3(app.segment);
                app.hpatch1 = patch(app.View3D, isosurface(ss, 0.5), ...
                    'FaceColor','red','EdgeColor','none','FaceAlpha',0.35);
                reducepatch(app.hpatch1 ,0.6);
            end
            hold(app.View3D,'off');

            % Make it all look good
            camlight(app.View3D);
            lighting(app.View3D,'gouraud');
            lightangle(app.View3D,0,0);
            view(app.View3D, [0 0 -1]);
            % DataAspectRatio: [X Y Z] = [col=dim2, row=dim1, slice=dim3]
            daspect(app.View3D, [app.pixdim(2), app.pixdim(1), app.pixdim(3)]);
            axis(app.View3D,'off');

            % Compute volume extents in physical mm (plot space is voxel indices
            % but daspect scales them, so limits must still be in voxel units).
            % Use the largest half-extent across all three axes so nothing clips.
            nRow = size(app.segment,1);
            nCol = size(app.segment,2);
            nSli = size(app.segment,3);
            cx = nCol/2;  cy = nRow/2;  cz = nSli/2;

            % Half-extents in physical mm, then convert back to voxel units
            hx = cx;                                     % col voxels
            hy = cy;                                     % row voxels
            hz = cz * (app.pixdim(3)/app.pixdim(1));    % slices scaled to col-voxel units
            R  = max([hx, hy, hz]) * 1.1;

            xlim(app.View3D, [cx-R, cx+R]);
            ylim(app.View3D, [cy-R, cy+R]);
            zlim(app.View3D, [cz-R*app.pixdim(1)/app.pixdim(3), cz+R*app.pixdim(1)/app.pixdim(3)]);

            app.oriAxis_View3D = app.drawOriAxis(app.View3D);

            % axis 'off' makes the axes invisible; keep it pickable so drag-rotate works anywhere on it
            app.View3D.PickableParts = 'all';

            % Re-apply the current rotation (patches + orientation widget)
            if any(app.rotAngles ~= 0)
                app.rotateView3D([0 0], app.rotAngles);
            end

            % keep the pan (the camera was reset by view() above)
            app.applyCamPan(app.View3D, app.view3DPan);
        end

        % -----------------------------------------------------------------
        % Rotate the View3D patches and orientation widget from oldAng to
        % newAng ([pitch yaw], same convention as app.rotAngles). Old rotation
        % is undone first (in reverse order), so the result always equals
        % Rx(pitch) then Ry(yaw) about the volume centre, like a fresh redraw.
        % -----------------------------------------------------------------
        function rotateView3D(app, oldAng, newAng)
            sz = size(app.segment);
            ctr = [sz(2) sz(1) sz(3)]/2;        % [col row slice] = plot [X Y Z]

            P = gobjects(0);
            if app.isSegmentationLoaded
                for ii = 1:numel(app.patchMasks)
                    h = app.patchMasks{ii};
                    if ~isempty(h) && isgraphics(h) && isequal(ancestor(h,'axes'), app.View3D)
                        P(end+1) = h; %#ok<AGROW>
                    end
                end
            elseif ~isempty(app.hpatch1) && isgraphics(app.hpatch1)
                P = app.hpatch1;
            end
            if ~isempty(P)
                if oldAng(2) ~= 0, rotate(P, [0 1 0], -oldAng(2), ctr); end
                if oldAng(1) ~= 0, rotate(P, [1 0 0], -oldAng(1), ctr); end
                if newAng(1) ~= 0, rotate(P, [1 0 0],  newAng(1), ctr); end
                if newAng(2) ~= 0, rotate(P, [0 1 0],  newAng(2), ctr); end
            end

            % orientation widget: redraw fresh, then rotate with the data
            app.oriAxis_View3D = app.drawOriAxis(app.View3D);
            if newAng(1) ~= 0, app.rotateOriAxis(app.oriAxis_View3D, [1 0 0], newAng(1)); end
            if newAng(2) ~= 0, app.rotateOriAxis(app.oriAxis_View3D, [0 1 0], newAng(2)); end
        end

        % -----------------------------------------------------------------
        % Order in which the voxel axes of a nifti segmentation have to be
        % permuted to match the array layout of the loaded 4D flow data.
        % The nifti header says which anatomical axis (R-L, A-P, F-H) each voxel
        % axis runs along (dominant entry of each row of the affine, which also
        % holds for scans with some angulation); the loaded data says the same
        % through the labels of app.ori. If one of the two cannot be decided, the
        % earlier rule is used (permute [2 1 3] unless the affine is axis aligned).
        % -----------------------------------------------------------------
        function perm = niftiPermutation(app, info)
            T = double(info.Transform.T(1:3,1:3));   % [i j k 1] * T = [x y z 1] : one row per voxel axis
            [~, wax] = max(abs(T), [], 2);           % dominant world axis (1 = R-L, 2 = A-P, 3 = F-H) per voxel axis
            wax = wax(:)';

            expAx = zeros(1,3);                      % world axis of the dims of the 4D flow array
            try
                labs = {app.ori.vxlabel, app.ori.vylabel, app.ori.vzlabel};
                for d = 1:3
                    L = upper(labs{d}(1));
                    if any(L == 'RL'),     expAx(d) = 1;
                    elseif any(L == 'AP'), expAx(d) = 2;
                    elseif any(L == 'FH'), expAx(d) = 3;
                    end
                end
            catch
            end

            if numel(unique(wax)) == 3 && numel(unique(expAx)) == 3 && all(expAx > 0)
                perm = zeros(1,3);
                for d = 1:3
                    perm(d) = find(wax == expAx(d));
                end
            else
                % fallback: previous rule
                Rn = T ./ vecnorm(T);
                isAxisAligned = true;
                for i = 1:3
                    if sum(abs(Rn(:,i)) > 1e-3) ~= 1
                        isAxisAligned = false;
                        break
                    end
                end
                perm = [1 2 3];
                if ~isAxisAligned, perm = [2 1 3]; end
            end

            % sizes the segmentation can have: the loaded 4D flow data, its uncropped size
            sz = double(info.ImageSize(:))';  sz = [sz ones(1,3-numel(sz))];  sz = sz(1:3);
            targets = zeros(0,3);
            try, targets(end+1,:) = size(app.angio,1:3); catch, end
            try, targets(end+1,:) = double(app.res(1:3)); catch, end
            try
                if app.isRawDataCropped, targets(end+1,:) = size(app.mask,1:3); end
            catch
            end
            fits = @(p) ~isempty(targets) && any(all(targets == sz(p), 2));

            % A nifti saved without orientation (e.g. from imtool3d, which calls niftiwrite without a
            % header) has an identity affine (1 mm voxels, no rotation or flips). Such a file holds the
            % array exactly as it was shown, i.e. in the layout of the 4D flow data: do not permute.
            noOrient = max(abs(T(:) - reshape(eye(3),[],1))) < 1e-6;
            note = '';
            if noOrient && (isempty(targets) || fits([1 2 3]))
                perm = [1 2 3];
                note = ' (no orientation in the nifti header, e.g. saved from imtool3d: array taken as it is)';
            elseif ~isempty(targets) && ~fits(perm)
                if fits([1 2 3])
                    perm = [1 2 3];
                    note = ' (the header order does not give the size of the 4D flow data, the array already does)';
                else
                    fprintf(['WARNING: nifti segmentation has size [%s]; permute [%s] gives [%s], which is not the size ' ...
                        'of the 4D flow data ([%s]).\n'], num2str(sz), num2str(perm), num2str(sz(perm)), num2str(targets(1,:)));
                end
            end
            fprintf('Nifti segmentation: voxel axes run along world axes [%s], flow data along [%s] -> permute [%s]%s\n', ...
                num2str(wax), num2str(expAx), num2str(perm), note);
        end

        % -----------------------------------------------------------------
        % Nifti header for a mask saved from the manual segmentation tool.
        %   sz   : size of the mask, in the array layout of the 4D flow data
        %   info : header for niftiwrite;  perm : permutation of the voxel axes of that file
        %          relative to the array (the mask is written with ipermute(mask, perm))
        % 1) A nifti segmentation was loaded and the mask still has its size: its own header is
        %    used, the mask goes back to the voxel axes of the loaded file (same world coordinates).
        % 2) Otherwise a header is built from the loaded data: each array dimension runs along the
        %    axis (and in the direction) given by app.ori, with the voxel size app.pixdim, the
        %    centre of the volume at the origin. Angulation and offcentre of the scan are not
        %    included, so this gives orientation and voxel size but not the position in the scanner.
        % Directions follow the NIfTI convention (+x = right, +y = anterior, +z = superior).
        % -----------------------------------------------------------------
        function [info, perm] = niftiExportInfo(app, sz)
            sz = double(sz(1:3));
            if ~isempty(app.segNiftiInfo)
                perm = app.segNiftiPerm;
                szFile = zeros(1,3);  szFile(perm) = sz;
                if isequal(szFile, double(app.segNiftiInfo.ImageSize(1:3)))
                    info = app.segNiftiInfo;
                    return
                end
            end

            perm = [1 2 3];
            labs = {app.ori.vxlabel, app.ori.vylabel, app.ori.vzlabel};
            voxel = double(app.pixdim(:))';  voxel = voxel(1:3);
            T = eye(4);
            for d = 1:3
                switch upper(labs{d}(end))      % direction in which the index of this dimension increases
                    case 'R', v = [ 1  0  0];
                    case 'L', v = [-1  0  0];
                    case 'A', v = [ 0  1  0];
                    case 'P', v = [ 0 -1  0];
                    case 'H', v = [ 0  0  1];
                    case 'F', v = [ 0  0 -1];
                    otherwise
                        error('FlowProcessing:niftiExport', 'unknown orientation label %s', labs{d});
                end
                T(d,1:3) = voxel(d) * v;
            end
            T(4,1:3) = -((sz + 1) / 2) * T(1:3,1:3);      % volume centre at the origin ([i j k 1] * T, 1-based)

            % start from the default header of niftiwrite and fill in the geometry
            f = [tempname '.nii'];
            niftiwrite(zeros(sz, 'uint8'), f);
            info = niftiinfo(f);
            delete(f);
            info.PixelDimensions = voxel;
            info.SpaceUnits      = 'Millimeter';
            info.Transform       = affine3d(T);
            info.TransformName   = 'Sform';
        end

        % -----------------------------------------------------------------
        % PAN: drag with the middle mouse button (or shift + left button) moves
        % the scene with the mouse on the 3D views (Loading tab, Maps tab - both
        % panels together - and Flow tab). The camera and its target are shifted
        % together, so the rotation/zoom state is unchanged. Redraws that reset
        % the camera re-apply the stored shift (applyCamPan).
        % -----------------------------------------------------------------
        function [axs, key] = viewAxesAtMouse(app)
            % 3D axes (group) of the current tab that lie under the mouse pointer
            axs = []; key = '';
            sel = app.TabGroup.SelectedTab;
            if sel == app.FlowandPulseWaveVelocityTab
                if ~isempty(app.flowPulsatile_vol), axs = app.View3D_2; key = 'Flow'; end
            elseif strcmp(sel.Title, 'Loading and Preprocessing')
                axs = app.View3D; key = 'View3D';
            elseif strcmp(sel.Title, 'Maps')
                axs = [app.VisualizationPlot, app.MapPlot]; key = 'Maps';
                if strcmp(app.VisOptionsDropDown.Value,'None'), axs = app.MapPlot; end
            end
            if isempty(axs), return, end
            cp = app.FlowProcessingUIFigure.CurrentPoint;
            over = false;
            for k = 1:numel(axs)
                pos = getpixelposition(axs(k), true);
                if cp(1) >= pos(1) && cp(1) <= pos(1)+pos(3) && cp(2) >= pos(2) && cp(2) <= pos(2)+pos(4)
                    over = true; break
                end
            end
            if ~over, axs = []; key = ''; end
        end

        function started = panPress(app)
            started = false;
            if app.isAnimating, return, end
            [axs, key] = app.viewAxesAtMouse();
            if isempty(axs), return, end
            fig = app.FlowProcessingUIFigure;
            app.panState = struct('key',key,'axs',axs,'last',fig.CurrentPoint,'t',tic);
            fig.WindowButtonMotionFcn = @(~,~) panMove(app);
            fig.WindowButtonUpFcn     = @(~,~) panRelease(app);
            started = true;
        end

        function panMove(app)
            if toc(app.panState.t) < 0.02, return, end      % throttle
            app.panState.t = tic;
            fig = app.FlowProcessingUIFigure;
            cp  = fig.CurrentPoint;
            d   = cp - app.panState.last;
            app.panState.last = cp;
            if all(d == 0), return, end
            axs = app.panState.axs;
            for k = 1:numel(axs)
                dc = app.panCamera(axs(k), d(1), d(2));      % [right up] shift of this axes
                switch app.panState.key
                    case 'View3D'
                        app.view3DPan = app.view3DPan + dc;
                    case 'Maps'
                        if isequal(axs(k), app.VisualizationPlot)
                            app.mapPan.vis = app.mapPan.vis + dc;
                        else
                            app.mapPan.map = app.mapPan.map + dc;
                        end
                    case 'Flow'
                        app.flowViewUserSet = true;          % keep the camera across redraws
                end
            end
        end

        function panRelease(app)
            fig = app.FlowProcessingUIFigure;
            fig.WindowButtonMotionFcn = '';
            fig.WindowButtonUpFcn     = '';
        end

        function dc = panCamera(~, ax, dxPix, dyPix)
            % Move camera + target so the scene follows the mouse (pixels).
            % Returns the shift in camera coordinates [right up] (data units).
            dc  = [0 0];
            pos = ax.CameraPosition;  tgt = ax.CameraTarget;  up = ax.CameraUpVector;
            v = tgt - pos;  dist = norm(v);
            if dist == 0, return, end
            v = v/dist;
            r = cross(v, up);  nr = norm(r);
            if nr == 0, return, end
            r = r/nr;  u = cross(r, v);
            px = getpixelposition(ax, true);
            s  = 2*dist*tand(ax.CameraViewAngle/2) / max(min(px(3:4)), 1);   % data units per pixel
            dc = -s*[dxPix dyPix];
            delta = dc(1)*r + dc(2)*u;
            ax.CameraUpVector = up;     % set first: it must not be recomputed while position/target are set one by one
            ax.CameraPosition = pos + delta;
            ax.CameraTarget   = tgt + delta;
            pw = getappdata(ax,'panWorld');
            if isempty(pw), pw = [0 0 0]; end
            setappdata(ax,'panWorld',  pw + delta);
            setappdata(ax,'panTarget', ax.CameraTarget);
        end

        function applyCamPan(~, ax, c)
            % Re-apply a stored pan [right up] after the camera was reset.
            % No-op when the camera is still in the panned state.
            if all(c == 0), return, end
            st = getappdata(ax,'panTarget');
            if ~isempty(st) && norm(ax.CameraTarget - st) <= 1e-6*(1+norm(st)), return, end
            pos = ax.CameraPosition;  tgt = ax.CameraTarget;  up = ax.CameraUpVector;
            v = tgt - pos;  dist = norm(v);
            if dist == 0, return, end
            v = v/dist;
            r = cross(v, up);  nr = norm(r);
            if nr == 0, return, end
            r = r/nr;  u = cross(r, v);
            delta = c(1)*r + c(2)*u;
            ax.CameraUpVector = up;
            ax.CameraPosition = pos + delta;
            ax.CameraTarget   = tgt + delta;
            setappdata(ax,'panWorld',  delta);
            setappdata(ax,'panTarget', ax.CameraTarget);
        end

        function removeCamPan(~, ax)
            % Undo the pan that is currently applied to the camera (if any)
            st = getappdata(ax,'panTarget');
            if isempty(st), return, end
            if norm(ax.CameraTarget - st) <= 1e-6*(1+norm(st))
                pw = getappdata(ax,'panWorld');
                if ~isempty(pw)
                    up = ax.CameraUpVector;
                    ax.CameraUpVector = up;
                    ax.CameraPosition = ax.CameraPosition - pw;
                    ax.CameraTarget   = ax.CameraTarget   - pw;
                end
            end
            setappdata(ax,'panTarget',[]);
            setappdata(ax,'panWorld',[]);
        end

        % -----------------------------------------------------------------
        % Mouse drag on View3D (Loading tab) or VisualizationPlot (Maps tab,
        % 3D modes) rotates it, using the same angles the old arrow buttons
        % changed (rotAngles / rotAngles2). Started from the figure's
        % WindowButtonDownFcn; the mouse wheel zooms (see ScrollWheel).
        % -----------------------------------------------------------------
        function startedDrag = camAxesPress(app, obj)
            startedDrag = false;
            if isempty(obj) || app.isAnimating, return, end
            try
                axp = ancestor(obj, 'axes');
            catch
                return
            end
            if isempty(axp), return, end

            key = '';
            if isequal(axp, app.View3D) && strcmp(app.TabGroup.SelectedTab.Title, 'Loading and Preprocessing')
                key = 'View3D';
            elseif isequal(axp, app.VisualizationPlot) && strcmp(app.TabGroup.SelectedTab.Title, 'Maps') ...
                    && ~contains(app.VisOptionsDropDown.Value, 'slice-wise')
                key = 'VisPlt';
            end
            if isempty(key), return, end

            fig = app.FlowProcessingUIFigure;
            app.camDrag = struct('key',key,'last',fig.CurrentPoint,'dirty',false,'t',tic);
            fig.WindowButtonMotionFcn = @(~,~) camAxesDrag(app);
            fig.WindowButtonUpFcn     = @(~,~) camAxesRelease(app);
            startedDrag = true;
        end

        function camAxesDrag(app)
            if toc(app.camDrag.t) < 0.03, return, end      % throttle
            app.camDrag.t = tic;
            fig = app.FlowProcessingUIFigure;
            cp  = fig.CurrentPoint;
            d   = cp - app.camDrag.last;
            app.camDrag.last = cp;
            if all(d == 0), return, end
            dYaw   = -0.4*d(1);     % drag right = old 'rotate right' button
            dPitch = -0.4*d(2);     % drag up    = old 'rotate up' button
            switch app.camDrag.key
                case 'View3D'
                    newAng = app.rotAngles + [dPitch dYaw];
                    app.rotateView3D(app.rotAngles, newAng);
                    app.rotAngles = newAng;
                case 'VisPlt'
                    a = app.rotAngles2;
                    a(1) = a(1) + dPitch;
                    a(2) = a(2) + dYaw;
                    app.rotAngles2 = a;
                    ax = app.VisualizationPlot;
                    view(ax, [0 0 1]);
                    camorbit(ax, a(2), a(1), [1 1 0]);
                    camroll(ax, a(3));
                    app.applyCamPan(ax, app.mapPan.vis);      % pan is anchored to the screen
                    app.camDrag.dirty = true;
            end
        end

        function camAxesRelease(app)
            fig = app.FlowProcessingUIFigure;
            fig.WindowButtonMotionFcn = '';
            fig.WindowButtonUpFcn     = '';
            % the map projection depends on rotAngles2 too: refresh once the drag ends
            if strcmp(app.camDrag.key,'VisPlt') && app.camDrag.dirty && ~contains(app.MapType.Value,'None')
                viewMap(app);
            end
            app.camDrag.dirty = false;
        end

        function reset3DSegmentationAndCenterline(app)
            % Initialize figure
            app.flowViewUserSet = false;
            app.flowPickIdx = [];
            app.UpdatePlaneButton.Visible = 'off';
            app.ViewCurrentVectorsCheckBox.Visible = 'off';
            delete(findall(app.View3D_2,'Tag','flowPickVectors'));
            colorbar(app.View3D_2,'off')
            cla(app.View3D_2);

            currSeg = app.getCurrentSeg(app.SegTimeframeSpinner.Value);
            currSeg = smooth3(double(currSeg));

            hpatch = patch(app.View3D_2,isosurface(currSeg,0.5),'FaceAlpha',0.20);
            reducepatch(hpatch,0.6);
            set(hpatch,'FaceColor',[0.7 0.7 0.7],'EdgeColor', 'none','PickableParts','none');

            unqBranches = unique(app.branchList(:,4));
            c = lines(length(unqBranches));
            for b = 1:length(unqBranches)
                % extract coordinates for branch and plot
                currBranch = find(app.branchList(:,4) == b);
                hline(b) = line(app.View3D_2, ...
                    app.branchList(currBranch,2),app.branchList(currBranch,1),app.branchList(currBranch,3),...
                    'Color',c(b,:),'Marker','.','MarkerSize',12,'LineStyle','none');
            end

            % make it look good
            axis(app.View3D_2, 'vis3d')
            axis(app.View3D_2, 'off')
            colormap(app.View3D_2,'colorcube')
            camlight(app.View3D_2);
            lighting(app.View3D_2,'gouraud');
            view(app.View3D_2, [0 0 -1]);
            daspect(app.View3D_2,[1 1 1])

            % Put the number labels on the CenterlinePlot
            numString_val = num2str(unqBranches);
            for i = 1:length(unqBranches)
                %find rows where textint = branchList(:,4) and take the mid point
                temp = app.branchList(app.branchList(:,4) == i,1:3);
                textLoc(i,1:3) = temp(round(size(temp,1)/2),:);
            end
            Ntxt = text(app.View3D_2,textLoc(unqBranches,2)+1,textLoc(unqBranches,1)+1,textLoc(unqBranches,3)+1,...
                numString_val,'Color','k','FontSize',20,'FontWeight', 'bold','Margin', 1,...
                'HitTest','off','PickableParts','none');

            % update view angle
            camorbit(app.View3D_2,app.rotAngles(2),app.rotAngles(1),[1 1 0])

            if length(unqBranches) > 1
                app.BranchDropDown.Items = string(unqBranches);
            else
                app.BranchDropDown.Items = {'1'};
            end
        end

        function view3D_wParams(app)

            currSeg = app.getCurrentSeg(app.SegTimeframeSpinner.Value);

            % indices for flow plotting
            x = round(app.branchActual(:,1));
            y = round(app.branchActual(:,2));
            z = round(app.branchActual(:,3));
            index = sub2ind(size(currSeg),x,y,z);

            % keep the camera if the user has rotated/zoomed the view
            keepCam = [];
            if app.flowViewUserSet
                keepCam = struct('CameraPosition',  app.View3D_2.CameraPosition, ...
                                 'CameraTarget',    app.View3D_2.CameraTarget, ...
                                 'CameraUpVector',  app.View3D_2.CameraUpVector, ...
                                 'CameraViewAngle', app.View3D_2.CameraViewAngle);
            end

            %reset figure
            cla(app.View3D_2);
            colorbar(app.View3D_2,'off');

            hpatch = patch(app.View3D_2, isosurface(smooth3(double(currSeg)),0.5),'FaceAlpha',0.25);
            reducepatch(hpatch,0.6);
            set(hpatch,'FaceColor',[0.7 0.7 0.7],'EdgeColor', 'none','PickableParts','none');

            % grab parameter from drop-down, and set colorbar description
            switch app.ParameterDropDown.Value
                case 'total flow'
                    cdata = app.flowPerHeartCycle_vol(index);
                    axisText = 'flow (mL/cycle)';
                case 'peak flow'
                    cdata = max(app.flowPulsatile_vol(index,:),[],2);
                    axisText = 'peak flow (mL/s)';
                case 'mean velocity'
                    cdata = mean(app.flowPulsatile_vol(index,:)./app.area_val,2);
                    axisText = 'mean velocity (cm/s)';
                case 'peak velocity'
                    cdata = max(app.flowPulsatile_vol(index,:)./app.area_val,[],2);
                    axisText = 'peak velocity (cm/s)';
            end

            hSurface = surface(app.View3D_2,'XData',[y(:) y(:)],'YData',[x(:) x(:)],'ZData',[z(:) z(:)],...
                'CData',[cdata(:) cdata(:)],'FaceColor','none','EdgeColor','flat',...
                'Marker','.','MarkerSize',12,'PickableParts','none', ...   % clicks go to the axes (View3D_2ButtonDown)
                'Tag','flowCenterline');

            caxis(app.View3D_2,[min(cdata) max(cdata)]);
            colormap(app.View3D_2,jet)
            cbar = colorbar(app.View3D_2);
            set(get(cbar,'xlabel'),'string',axisText,'fontsize',16,'Color','black');
            set(cbar,'FontSize',14,'color','black','Location','west');
            % lower-left corner, above the 'Reset view' button / 'Display distance' checkbox
            cbar.Units = 'pixels';
            pos = cbar.Position;
            cbar.Position = [8 48 pos(3) 230];

            % make it look good
            axis(app.View3D_2, 'vis3d')
            axis(app.View3D_2, 'off')
            camlight(app.View3D_2);
            lighting(app.View3D_2,'gouraud');
            view(app.View3D_2, [0 0 -1]);
            daspect(app.View3D_2,[1 1 1])

            % Put the number labels on the CenterlinePlot
            str = app.PWVPoints.Value;

            if app.DisplayDistanceCheckbox.Value
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                textint = app.FullBranchDistance(minIdx:5:minIdx2);
                textint2 = minIdx:5:minIdx2;
            else
                ptRange = str2num(str);
                ptRange(ptRange>length(app.branchActual)) = [];
                textint2 = ptRange(1:5:end); textint = textint2;
            end

            numString_val = num2str(textint);
            numString_val = strsplit(numString_val);

            c = winter(length(textint2));
            fontSz = 14;round(length(textint2)/2);
            for C = 1:length(textint2)
                Ntxt(C) = text(app.View3D_2,app.branchActual(textint2(C),2)-2,app.branchActual(textint2(C),1),app.branchActual(textint2(C),3),numString_val{C},...
                    'Color','k','HorizontalAlignment','right',...
                    'FontSize',fontSz,'FontWeight','Bold','HitTest','off','PickableParts','none','Tag','flowCenterlineNum');
            end

            % update view angle (or restore the user's own rotate/zoom state)
            if ~isempty(keepCam)
                set(app.View3D_2, keepCam);
                delete(findall(app.View3D_2,'Type','light'));
                camlight(app.View3D_2);
            else
                camorbit(app.View3D_2,app.rotAngles(2),app.rotAngles(1),[1 1 0])
            end
            % use our own drag/scroll handling (View3D_2ButtonDown) instead of the built-in axes interactions
            try disableDefaultInteractivity(app.View3D_2); catch, end
            try app.View3D_2.Interactions = []; catch, end
            try app.View3D_2.Toolbar.Visible = 'off'; catch, end
            app.View3D_2.PickableParts = 'all';
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo)
                app.planeGizmo.redraw();        % the axes were cleared above
            end
            drawSavedVessels(app);              % checked saved vessels (the axes were cleared above)
            applyCenterlineVisibility(app);
            drawnow;
        end

        function applyCenterlineVisibility(app)
            % 'show centerline': the centerline coloured by the parameter, its point numbers, the colorbar
            % and the marker of the inspected point; unchecked = clean view of the surface and the saved vessels
            if isempty(app.ShowCenterlineCheckBox) || ~isvalid(app.ShowCenterlineCheckBox), return, end
            vis = matlab.lang.OnOffSwitchState(app.ShowCenterlineCheckBox.Value);
            ax = app.View3D_2;
            tags = {'flowCenterline', 'flowCenterlineNum', 'flowPick', 'flowPickText'};
            for k = 1:numel(tags)
                h = findall(ax, 'Tag', tags{k});
                if ~isempty(h), set(h, 'Visible', vis); end
            end
            try
                cb = findall(app.SegmentationAndCenterline, 'Type', 'colorbar');
                if ~isempty(cb), set(cb, 'Visible', vis); end
            catch
            end
        end

        % Value changed function: ShowCenterlineCheckBox
        function ShowCenterlineCheckBoxValueChanged(app, ~)
            applyCenterlineVisibility(app);
        end

        function plotWaveforms(app)

            % grab waveforms
            x = round(app.branchActual(:,1));
            y = round(app.branchActual(:,2));
            z = round(app.branchActual(:,3));
            index = sub2ind(size(app.aorta_seg),x,y,z);
            waveforms = app.flowPulsatile_vol(index,:);

            if contains(app.ParameterDropDown.Value,'flow')
                plotString = 'flow (mL/s)';
            else
                waveforms = waveforms./app.area_val;
                plotString = 'Velocity (cm/s)';
            end
            view3D_wParams(app);

            str = app.PWVPoints.Value;

            ptRange = [];
            if app.DisplayDistanceCheckbox.Value
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                ptRange = minIdx:minIdx2;
            else
                ptRange = str2num(str);
                ptRange(ptRange>length(app.branchActual)) = [];
                % reset the string to correct max
                outNums = sscanf(str,'%i:%i:%i');
                if length(outNums)==2
                    app.PWVPoints.Value = sprintf('%i:%i',outNums(1),ptRange(end));
                elseif length(outNums)==3
                    app.PWVPoints.Value = sprintf('%i:%i:%i',outNums(1),outNums(2),ptRange(end));
                end
            end

            waveforms = waveforms(ptRange,:);

            % plot
            card_time = [0:app.nframes-1]*app.timeres;
            c = winter(size(waveforms,1));
            if size(waveforms,1) > 5
                alpha = linspace(0.8,0.3,size(waveforms,1));
            else
                alpha = 0.8*ones(1,size(waveforms,1));
            end
            c = cat(2,c,alpha');

            colorbar(app.WaveformsDisplay,'off')
            cla(app.WaveformsDisplay);
            title(app.WaveformsDisplay,'');     % clear any previous point-highlight title
            hold(app.WaveformsDisplay,'on');
            for ii = 1:size(waveforms,1)
                plot(app.WaveformsDisplay,card_time,waveforms(ii,:)','Color',c(ii,:),...
                    'LineWidth',2)
            end
            xlim(app.WaveformsDisplay,[0 max(card_time)])
            app.WaveformsDisplay.XLabel.String = 'Cardiac Time (ms)';
            app.WaveformsDisplay.YLabel.String = plotString;

            if numel(ptRange) > 1
                colormap(app.WaveformsDisplay,winter);
                cbar = colorbar(app.WaveformsDisplay);
                set(get(cbar,'title'),'string','Point','fontsize',14,'Color','black');
                set(cbar,'FontName','Calibri','FontSize',10,'color','black');
            end

            % display a max of 5 points on cbar
            if app.DisplayDistanceCheckbox.Value
                set(get(cbar,'title'),'string','Distance (mm)','fontsize',12,'Color','black');
                if size(waveforms,1) < 11
                    cbar.Ticks = linspace(0, 1, size(waveforms,1)) ;
                    cbar.TickLabels = num2cell(app.FullBranchDistance(minIdx:minIdx2));
                else
                    cbar.Ticks = linspace(0, 1, 5) ;
                    cbar.TickLabels = num2cell(round(linspace(double(app.FullBranchDistance(minIdx)),...
                        double((app.FullBranchDistance(minIdx2))),5)));
                end
            else
                if size(waveforms,1) < 11
                    cbar.Ticks = linspace(0, 1, size(waveforms,1)) ;
                    cbar.TickLabels = num2cell(ptRange);
                else
                    cbar.Ticks = linspace(0, 1, 5) ;
                    cbar.TickLabels = num2cell(round(linspace(double(min(ptRange)),double(max(ptRange)),5)));
                end
            end
            hold(app.WaveformsDisplay,'off');

            % re-apply the clicked-point highlight (cla above removed it)
            if ~isempty(app.flowPickIdx) && app.flowPickIdx <= size(app.branchActual,1)
                highlightFlowPoint(app, app.flowPickIdx);
            end
            drawSavedVessels(app);              % checked saved vessels
        end

        function highlightFlowPoint(app, idx)
            % Mark centerline point idx in the 3D view and overlay its curve
            % (thick black) on the waveform plot.
            if isempty(idx) || idx < 1 || idx > size(app.branchActual,1)
                return
            end
            app.flowPickIdx = idx;
            % the Vessel drop-down shows the saved vessel of this point, or '(select vessel)' for any
            % other point (so choosing a vessel again always triggers the jump)
            vsel = '(select vessel)';
            kv = [];
            if ~isempty(app.savedVessels)
                kv = find([app.savedVessels.idx] == idx, 1);
                if ~isempty(kv) && any(strcmp(app.VesselDropDown.Items, app.savedVessels(kv).name))
                    vsel = app.savedVessels(kv).name;
                end
            end
            app.VesselDropDown.Value = vsel;
            app.UpdatePlaneButton.Visible = 'on';       % offer plane/contour editing for the inspected point
            app.ViewCurrentVectorsCheckBox.Visible = 'on';

            % --- 3D marker (plot space: X = col, Y = row, Z = slice) ---
            ax3 = app.View3D_2;
            delete(findall(ax3,'Tag','flowPick'));
            delete(findall(ax3,'Tag','flowPickText'));
            delete(findall(ax3,'Tag','flowPickContour'));
            p = double(app.branchActual(idx,:));

            % --- waveform for this point ---
            siz = size(app.aorta_seg);
            lin = sub2ind(siz(1:3), round(p(1)), round(p(2)), round(p(3)));
            wf  = app.flowPulsatile_vol(lin,:);
            wfFlow = wf;
            if ~contains(app.ParameterDropDown.Value,'flow')
                wf = wf./app.area_val(idx,:);
            end

            % value of the parameter currently shown on the 3D map (same definitions as view3D_wParams)
            switch app.ParameterDropDown.Value
                case 'total flow',    val = app.flowPerHeartCycle_vol(lin);
                case 'peak flow',     val = max(wfFlow);
                case 'mean velocity', val = mean(wf);
                case 'peak velocity', val = max(wf);
                otherwise,            val = NaN;
            end
            if abs(val) >= 100
                valStr = sprintf('%.0f', val);
            else
                valStr = sprintf('%.3g', val);
            end

            held = ishold(ax3); hold(ax3,'on');
            plot3(ax3, p(2), p(1), p(3), 'o', 'MarkerSize',14, 'LineWidth',2.5, ...
                'MarkerFaceColor','w', 'MarkerEdgeColor','k', ...
                'Tag','flowPick', 'PickableParts','none');
            text(ax3, p(2)+3, p(1), p(3), valStr, ...
                'FontSize',16, 'FontWeight','bold', 'Color','k', ...
                'BackgroundColor','w', 'EdgeColor','k', 'Margin',3, ...
                'HorizontalAlignment','left', 'Clipping','off', ...
                'Tag','flowPickText', 'HitTest','off', 'PickableParts','none');

            % nearly transparent line along the vessel contour of the cross section at this point
            [cx, cy, cz] = app.flowContourLine(idx);
            if ~isempty(cx)
                plot3(ax3, cx, cy, cz, '-', 'Color',[0 0 0 0.3], 'LineWidth',3, ...
                    'Tag','flowPickContour', 'HitTest','off', 'PickableParts','none');
            end
            if ~held, hold(ax3,'off'); end
            applyCenterlineVisibility(app);
            app.drawCurrentVectors(idx, []);        % 'view current vectors' (if checked)
            card_time = (0:app.nframes-1)*app.timeres;

            axW = app.WaveformsDisplay;
            delete(findall(axW,'Tag','flowPickLine'));
            held = ishold(axW); hold(axW,'on');
            plot(axW, card_time, wf(:)', 'k-', 'LineWidth',4, ...
                'Tag','flowPickLine', 'PickableParts','none');
            % a saved vessel: its saved waveform as dashed line (compare with the current one)
            delete(findall(axW,'Tag','flowSavedLine'));
            if ~isempty(kv)
                sv = app.savedVessels(kv);
                if contains(app.ParameterDropDown.Value,'flow'), ws = sv.flow; else, ws = sv.meanV; end
                if ~isempty(ws)
                    plot(axW, sv.time, ws, '--', 'Color',[0.85 0 0.85], 'LineWidth',2.5, ...
                        'Tag','flowSavedLine', 'PickableParts','none');
                end
            end
            if ~held, hold(axW,'off'); end

            if ~isempty(app.FullBranchDistance) && numel(app.FullBranchDistance) >= idx
                ttl = sprintf('Point %i  (%.1f mm along vessel)', idx, app.FullBranchDistance(idx));
            else
                ttl = sprintf('Point %i', idx);
            end
            if ~isempty(kv)
                ttl = sprintf('%s - saved vessel "%s" (dashed: as saved)', ttl, app.savedVessels(kv).name);
            end
            title(axW, ttl, 'FontSize',14);
        end

        function [cx, cy, cz] = flowContourLine(app, idx)
            % Outline of the segmented vessel cross section at centerline point idx,
            % in the plot space of View3D_2 (X = column, Y = row, Z = slice).
            % Uses the contour masks / plane coordinates stored by the flow calculation.
            cx = []; cy = []; cz = [];
            if isempty(app.contours) || isempty(app.contourCoords) || ...
                    ~isfield(app.contourCoords,'x') || idx > size(app.contourCoords.x,1) || ...
                    idx > size(app.contours,1)
                return
            end
            W  = round(sqrt(size(app.contourCoords.x,2)));
            M  = reshape(double(app.contours(idx,:,1)), [W W]);
            Xr = reshape(double(app.contourCoords.x(idx,:)), [W W]);   % row positions (dim 1)
            Yc = reshape(double(app.contourCoords.y(idx,:)), [W W]);   % column positions (dim 2)
            Zs = reshape(double(app.contourCoords.z(idx,:)), [W W]);   % slice positions (dim 3)
            [cx, cy, cz] = maskOutline3D(M, Xr, Yc, Zs);
        end

        function drawCurrentVectors(app, idx, R)
            % Velocity vectors on the contour of centerline point idx (checkbox 'view current vectors'),
            % in the plot space of View3D_2 (X = column, Y = row, Z = slice), one single colour.
            %   R = [] : the stored contour;  R = result of planeFlow : the plane being edited
            % Arrow positions: plane pixels inside the contour every subsample-th voxel (as in the
            % 'centerline contours' vectors of the Maps tab), velocity linearly interpolated at the
            % frame of peak flow through the contour. Arrow lengths follow the quiver cutoff values of
            % the vis options dialog. The components are in the basis of the plane normal T, so the
            % vectors are perpendicular to the plane when the flow goes straight through it.
            ax3  = app.View3D_2;
            tagV = 'flowPickVectors';
            if isempty(idx) || idx < 1 || idx > size(app.branchActual,1) || ~app.ViewCurrentVectorsCheckBox.Value
                delete(findall(ax3,'Tag',tagV));
                return
            end
            try
                if isempty(R)
                    if isempty(app.contours) || isempty(app.contourCoords) || idx > size(app.contours,1)
                        delete(findall(ax3,'Tag',tagV)); return
                    end
                    W  = round(sqrt(size(app.contourCoords.x,2)));
                    M  = reshape(double(app.contours(idx,:,1)), [W W]);
                    Xr = reshape(double(app.contourCoords.x(idx,:)), [W W]);   % row positions (dim 1)
                    Yc = reshape(double(app.contourCoords.y(idx,:)), [W W]);   % column positions (dim 2)
                    Zs = reshape(double(app.contourCoords.z(idx,:)), [W W]);   % slice positions (dim 3)
                    p    = round(double(app.branchActual(idx,:)));
                    flow = app.flowPulsatile_vol(sub2ind(size(app.angio), p(1), p(2), p(3)), :);
                else
                    M  = double(R.mask(:,:,1));
                    Xr = R.Xr;  Yc = R.Yc;  Zs = R.Zs;
                    flow = R.flow;
                end

                % vis options dialog: subsample (it may not have been opened yet)
                subsample = 1;
                try
                    if isvalid(app.VisOptionsApp)
                        subsample = max(1, round(app.VisOptionsApp.SubsampleSlider.Value));
                    end
                catch
                end
                px = planeSeedPixels(M(:)', app.contourCoords.planeWidth, subsample);
                if isempty(px), delete(findall(ax3,'Tag',tagV)); return, end

                row = Xr(px);  col = Yc(px);  sl = Zs(px);   % column vectors, voxel indices
                [~, t] = max(abs(flow));
                t = max(1, min(t, size(app.v,5)));

                % velocity at the arrow positions: only the block of the volume around them is used
                sz = size(app.v);
                lo = max(1, floor([min(row) min(col) min(sl)]) - 1);
                hi = min(sz(1:3), ceil([max(row) max(col) max(sl)]) + 1);
                u  = zeros(numel(px), 3);
                for k = 1:3
                    Vk = double(app.v(lo(1):hi(1), lo(2):hi(2), lo(3):hi(3), k, t));
                    u(:,k) = interp3(Vk, col-lo(2)+1, row-lo(1)+1, sl-lo(3)+1, 'linear', 0);
                end
                u    = u / 10;                              % cm/s
                vmag = sqrt(sum(u.^2, 2));
                ok   = isfinite(vmag) & vmag > 0;
                if ~any(ok), delete(findall(ax3,'Tag',tagV)); return, end

                % plot X = column, Y = row, Z = slice -> components (v2, v1, v3)
                a = [app.visParams.minQuiver, app.visParams.maxQuiver * max(vmag(ok))/100] / mean(app.pixdim);   % mm -> voxels
                [F, V] = quiver3Dpatch(col(ok), row(ok), sl(ok), u(ok,2), u(ok,1), u(ok,3), [], a);

                h = findall(ax3,'Tag',tagV);
                if numel(h) > 1, delete(h(2:end)); h = h(1); end
                if isempty(h)
                    held = ishold(ax3); hold(ax3,'on');
                    patch(ax3, 'Faces',F, 'Vertices',V, 'FaceColor',[1 0 1], 'EdgeColor','none', ...
                        'FaceAlpha',0.9, 'FaceLighting','none', 'Tag',tagV, ...
                        'HitTest','off', 'PickableParts','none');
                    if ~held, hold(ax3,'off'); end
                else
                    set(h, 'Faces',F, 'Vertices',V);
                end
            catch err
                delete(findall(ax3,'Tag',tagV));
                fprintf('WARNING: the current vectors could not be drawn (%s)\n', err.message);
            end
        end

        function View3D_2ButtonDown(app, ~)
            % Mouse press on the flow-tab 3D view. Dragging rotates the view;
            % a press-and-release without moving picks the nearest centerline point.
            if isempty(app.flowPulsatile_vol) || isempty(app.branchActual)
                return
            end
            fig = app.FlowProcessingUIFigure;
            if strcmp(fig.SelectionType, 'extend'), return, end      % middle button = pan (handled in WindowButtonDown)
            planeEditorActive(app);             % drops the plane gizmo if its dialog is gone
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo) && app.planeGizmo.beginDrag(fig)
                % a ring of the plane gizmo was grabbed: rotate the plane instead of the view
                fig.WindowButtonMotionFcn = @(~,~) app.planeGizmo.dragTo(fig);
                fig.WindowButtonUpFcn     = @(~,~) planeGizmoRelease(app);
                return
            end
            app.flowDrag = struct('start',fig.CurrentPoint,'last',fig.CurrentPoint,'moved',false, ...
                'cp',app.View3D_2.CurrentPoint);
            fig.WindowButtonMotionFcn = @(~,~) flowViewDrag(app);
            fig.WindowButtonUpFcn     = @(~,~) flowViewRelease(app);
        end

        function planeGizmoRelease(app)
            fig = app.FlowProcessingUIFigure;
            fig.WindowButtonMotionFcn = '';
            fig.WindowButtonUpFcn     = '';
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo)
                app.planeGizmo.endDrag();       % hands the new orientation to the plane dialog
            end
        end

        function flowViewDrag(app)
            fig = app.FlowProcessingUIFigure;
            cp  = fig.CurrentPoint;
            if ~app.flowDrag.moved && norm(cp - app.flowDrag.start) < 4
                return          % still a click, not a drag
            end
            d = cp - app.flowDrag.last;
            app.flowDrag.moved = true;
            app.flowDrag.last  = cp;
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo)
                % editing a plane: turn the scene around the centre of the plane, not around the view centre
                orbitAboutPoint(app.View3D_2, -0.4*d(1), -0.4*d(2), app.planeGizmo.c);
            else
                camorbit(app.View3D_2, -0.4*d(1), -0.4*d(2), 'camera');
            end
            app.flowViewUserSet = true;
        end

        function flowViewRelease(app)
            fig = app.FlowProcessingUIFigure;
            fig.WindowButtonMotionFcn = '';
            fig.WindowButtonUpFcn     = '';
            if app.flowDrag.moved
                return
            end
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo)
                return          % editing a plane: a click must not change the inspected point
            end
            if ~app.ShowCenterlineCheckBox.Value
                return          % centerline hidden: nothing to pick
            end
            % it was a click: snap to the nearest centerline point (min distance to the pick ray)
            cp = app.flowDrag.cp;                   % [2 x 3] near/far points in data coordinates
            o  = cp(1,:);
            d  = cp(2,:) - cp(1,:);
            P  = double([app.branchActual(:,2), app.branchActual(:,1), app.branchActual(:,3)]);  % [X Y Z]
            w  = P - o;
            t  = (w*d') / (d*d');
            dist = sqrt(sum((P - (o + t.*d)).^2, 2));
            [~, idx] = min(dist);
            fprintf('Flow view click: centerline point %i\n', idx);
            highlightFlowPoint(app, idx);
        end

        function FlowProcessingUIFigureScrollWheel(app, event)
            % Mouse wheel over a 3D view zooms it
            sel = app.TabGroup.SelectedTab;
            axs = [];           % axes to test for the mouse position
            if sel == app.FlowandPulseWaveVelocityTab
                if ~isempty(app.flowPulsatile_vol), axs = app.View3D_2; end
            elseif strcmp(sel.Title, 'Loading and Preprocessing')
                axs = app.View3D;
            elseif strcmp(sel.Title, 'Maps')
                axs = [app.VisualizationPlot, app.MapPlot];     % zoom together
                if strcmp(app.VisOptionsDropDown.Value,'None'), axs = app.MapPlot; end
            end
            if isempty(axs), return, end

            fig = app.FlowProcessingUIFigure;
            cp  = fig.CurrentPoint;
            over = false;
            for k = 1:numel(axs)
                pos = getpixelposition(axs(k), true);       % [x y w h] relative to the figure
                if cp(1) >= pos(1) && cp(1) <= pos(1)+pos(3) && cp(2) >= pos(2) && cp(2) <= pos(2)+pos(4)
                    over = true; break
                end
            end
            if ~over, return, end

            f = 1.1^(-event.VerticalScrollCount);
            if strcmp(sel.Title, 'Maps')
                app.mapZoom = app.mapZoom*f;
                for k = 1:numel(axs)
                    camzoom(axs(k), f);
                end
            else
                camzoom(axs, f);
                if isequal(axs, app.View3D_2)
                    app.flowViewUserSet = true;
                end
            end
        end

        function maskSz = cropImage(app,img,img2)

            choice = 0;
            while choice == 0
                cropFig = figure(100);
                set(cropFig,'Units','normalized');
                set(cropFig,'Position',[0.0016 0.0481 0.4969 0.8454])
                set(cropFig,'Name','Draw rectangle to crop image')

                % View MIP
                imagesc(img);
                colormap('gray')
                c = prism(size(app.aorta_seg,4));
                ct = 0;
                if app.isSegmentationLoaded
                    if app.isTimeResolvedSeg
                        ct = ct+1;
                        hold(gca,'on');
                        h = imagesc(cat(3,c(1,1)*ones(size(img)),c(1,2)*ones(size(img)),c(1,3)*ones(size(img))));
                        set(h,'AlphaData',img2(:,:,ct))
                        hold(gca,'off');
                    else
                        for ii = app.getActiveMaskIndices()
                            ct = ct+1;
                            hold(gca,'on');
                            h = imagesc(cat(3,c(ii,1)*ones(size(img)),c(ii,2)*ones(size(img)),c(ii,3)*ones(size(img))));
                            set(h,'AlphaData',img2(:,:,ct))
                            hold(gca,'off');
                        end
                    end
                end
                axis equal off
                daspect([1 1 1]);

                h = drawrectangle(gca,'DrawingArea',[1 1 size(img,2)-1 size(img,1)-1]);
                maskSz = h.Position;
                maskSz(1:2) = floor(maskSz(1:2));
                maskSz(3:4) = ceil(maskSz(3:4));
                maskSz(maskSz<1) = 1;
                tmp_mask = zeros(size(img));
                tmp_mask(maskSz(2):(maskSz(2)+maskSz(4)), maskSz(1):(maskSz(1)+maskSz(3))) = 1;
                imgCropped = img.*tmp_mask;

                clf(cropFig);
                imagesc(imgCropped);
                colormap('gray')
                ct = 0;
                if app.isSegmentationLoaded
                    if app.isTimeResolvedSeg
                        ct = ct+1;
                        hold(gca,'on');
                        h = imagesc(cat(3,c(1,1)*ones(size(img)),c(1,2)*ones(size(img)),c(1,3)*ones(size(img))));
                        set(h,'AlphaData',img2(:,:,ct))
                        hold(gca,'off');
                    else
                        for ii = app.getActiveMaskIndices()
                            ct = ct+1;
                            hold(gca,'on');
                            h = imagesc(cat(3,c(ii,1)*ones(size(img)),c(ii,2)*ones(size(img)),c(ii,3)*ones(size(img))));
                            set(h,'AlphaData',img2(:,:,ct).*tmp_mask)
                            hold(gca,'off');
                        end
                    end
                end
                axis equal off
                daspect([1 1 1]);
                set(cropFig,'Name','Cropped image')
                choice = checkCrop;

            end
            % if cancel, reset the mask and img
            if choice == 2
                maskSz = [1 1 size(img,2)-1 size(img,1)-1];
            end
            % update cropped state
            if choice == 1
                app.isCropped = 1;
            end

            close(cropFig)
        end

        function app = cropRawData(app)

            % crop in time too
            str = app.FramesToUse.Value;
            ptRange = str2num(str);
            app.nframes = length(ptRange);

            [x, y, z] = ind2sub(size(app.mask),find(app.mask));
            lx = length(unique(x)); ly = length(unique(y)); lz = length(unique(z));
            maskIdx = find(app.mask);

            % crop velocity
            tempV = reshape(app.v(:,:,:,:,ptRange),[prod(app.res),3,app.nframes]);
            tempV = tempV(maskIdx,:,:);
            tempV = reshape(tempV,lx,ly,lz,3,app.nframes);
            app.v = tempV;
            app.vMean = mean(app.v,5);
            clear tempV

            % crop MAG
            tempMAG = reshape(app.MAG(:,:,:,ptRange),[prod(app.res),app.nframes]);
            tempMAG = tempMAG(maskIdx,:);
            tempMAG = reshape(tempMAG,lx,ly,lz,app.nframes);
            app.MAG = tempMAG;
            clear tempMAG;

            % update magWeightVel and angio
            [app.magWeightVel, app.angio] = calc_angio(app.MAG, app.v, app.VENC);

            % others to crop, segment and aorta_seg
            tempS = app.segment(:);
            tempS = tempS(maskIdx);
            tempS = reshape(tempS,lx,ly,lz);
            app.segment = tempS;
            clear tempS;
            if (app.isSegmentationLoaded)
                tempS = app.aorta_seg(:);
                tempS = reshape(tempS,length(tempS)/size(app.aorta_seg,4),size(app.aorta_seg,4));
                tempS = tempS(maskIdx,:);
                tempS = reshape(tempS,lx,ly,lz,size(app.aorta_seg,4));
                app.aorta_seg = tempS;
                clear tempS;
            else
                app.aorta_seg = app.segment;
            end
        end

        function updateMIPs(app)

            % colormap for multimask
            c = prism(size(app.aorta_seg,4));

            % Determine which mask indices are active (computed once for all 3 axes)
            if app.isSegmentationLoaded && ~app.isTimeResolvedSeg
                activeMasks = app.getActiveMaskIndices();
            end
            tSeg = app.SegTimeframeSpinner.Value;

            % Helper: overlay active mask projections onto a given axes
            function overlayMasks(ax, dim, imSize, alpha)
                if ~app.isSegmentationLoaded, return; end
                if app.isTimeResolvedSeg
                    hold(ax,'on');
                    img2 = reshape(max(app.aorta_seg(:,:,:,tSeg),[],dim), imSize);
                    h = imagesc(ax, cat(3, c(1,1)*ones(imSize), c(1,2)*ones(imSize), c(1,3)*ones(imSize)));
                    set(h,'AlphaData', alpha*img2);
                    hold(ax,'off');
                else
                    for ii = activeMasks
                        hold(ax,'on');
                        img2 = reshape(max(app.aorta_seg(:,:,:,ii),[],dim), imSize);
                        h = imagesc(ax, cat(3, c(ii,1)*ones(imSize), c(ii,2)*ones(imSize), c(ii,3)*ones(imSize)));
                        set(h,'AlphaData', 0.15*img2);
                        hold(ax,'off');
                    end
                end
            end

            % X axis MIP
            cla(app.AxesX);
            imSize = size(max(app.angio,[],1)); imSize = imSize(2:3);
            imagesc(app.AxesX,reshape(max(app.angio,[],1),imSize));
            overlayMasks(app.AxesX, 1, imSize, 0.25);
            set(app.AxesX,'XTickLabel','','YTickLabel','')
            colormap(app.AxesX,'gray'); axis(app.AxesX,'equal'); daspect(app.AxesX,[1 1 1]);
            set(app.AxesX,'DataAspectRatio',[app.pixdim(1) app.pixdim(3) 1])

            % Y axis MIP
            cla(app.AxesY);
            imSize = size(max(app.angio,[],2)); imSize = imSize([1,3]);
            imagesc(app.AxesY,reshape(max(app.angio,[],2),imSize));
            overlayMasks(app.AxesY, 2, imSize, 0.25);
            set(app.AxesY,'XTickLabel','','YTickLabel','')
            colormap(app.AxesY,'gray'); axis(app.AxesY,'equal'); daspect(app.AxesY,[1 1 1]);
            set(app.AxesY,'DataAspectRatio',[app.pixdim(2) app.pixdim(3) 1])

            % Z axis MIP
            cla(app.AxesZ);
            imSize = size(max(app.angio,[],3)); imSize = imSize([1,2]);
            imagesc(app.AxesZ,reshape(max(app.angio,[],3),imSize));
            overlayMasks(app.AxesZ, 3, imSize, 0.25);
            set(app.AxesZ,'XTickLabel','','YTickLabel','')
            colormap(app.AxesZ,'gray'); axis(app.AxesZ,'equal'); daspect(app.AxesZ,[1 1 1]);
            set(app.AxesZ,'DataAspectRatio',[app.pixdim(1) app.pixdim(2) 1])
        end

        function updateVisualization(app)

            if strcmp(app.VisOptionsDropDown.Value,'None'), return, end     % viewer turned off

            app.visPlaneKey = [];        % full redraw: rebuild the contour planes

            t = app.TimeframeSpinner.Value;
            if t == 0, t = 1; end

            % get segmentation via helper (eliminates duplicated block);
            % t can exceed nframes while multi-cycle pathlines are shown
            currSeg = app.getCurrentSeg(app.cardiacFrame(t));

            % grab vis parameters – use cached numeric values where possible
            if ~visOptionsOpen(app)
                scale = [0 round(app.VENC/10)];
                backgroundC = [1 1 1];
                axisText = [0 0 0];
                cmap = 'jet';
                cbarLoc = 'lower-left';
            else
                if isempty(app.visParams.maxVel)
                    app.visParams.maxVel = app.VENC/10;
                end
                scale      = [app.visParams.minVel, app.visParams.maxVel];
                backgroundC = visColor(app.VisOptionsApp.backgroundDropDown.Value);
                axisText    = visColor(app.VisOptionsApp.TextcolorDropDown.Value);
                cmap = app.VisOptionsApp.ColormapDropDown.Value;
                cbarLoc = app.VisOptionsApp.LocationDropDown.Value;
            end

            clim(app.VisualizationPlot, scale);
            colormap(app.VisualizationPlot, cmap);
            app.VisualizationGroup.BackgroundColor = backgroundC;
            app.VisualizationGroup.ForegroundColor = axisText;
            % these labels sit on top of the viewer: white, except on a white background
            labelC = [1 1 1];
            if all(backgroundC == 1), labelC = [0 0 0]; end
            app.TimeframeSpinnerLabel.FontColor = labelC;
            app.SliceSpinner_2Label.FontColor = labelC;
            set(get(app.cbar_vis,'xlabel'),'string','velocity (cm/s)','Color',axisText);
            set(app.cbar_vis,'FontSize',13,'color',axisText,'Location','west');
            pos = get(app.cbar_vis,'position');
            switch cbarLoc
                case 'lower-left'
                    pos = [0.01 0.02 pos(3) 0.2];
                case 'mid-left'
                    pos = [0.01 0.41 pos(3) 0.2];
                case 'upper-left'
                    pos = [0.01 0.75 pos(3) 0.2];
                case 'lower-right'
                    pos = [0.99-pos(3) 0.02 pos(3) 0.2];
                case 'mid-right'
                    pos = [0.99-pos(3) 0.41 pos(3) 0.2];
                case 'upper-right'
                    pos = [0.99-pos(3) 0.75 pos(3) 0.2];
            end
            set(app.cbar_vis,'position',pos);
            delete(findall(app.VisualizationPlot,'Type','light'))

            % toggle 3D surfaces
            % vis3Dsurface  = background anatomy shell (app.segment, full FOV)
            % vis3DSegsurface = vessel of interest (currSeg / aorta_seg)
            % Both use pixdim-scaled grids so they share the same mm coordinate space.
            surfSel   = app.VisOptionsApp.surfaceDropDown.Value;       % 'none' | '3D surface' | 'segmentation surface'
            surfColor = visColor(app.VisOptionsApp.surfaceColorDropDown.Value);
            surfAlpha = app.VisOptionsApp.surfaceOpacityEditField.Value;
            if strcmp(surfSel,'3D surface')
                if isempty(app.vis3Dsurface) || app.is3DChanged
                    app.vis3Dsurface = []; idxToRemove = [];
                    for ii = 1:numel(app.VisualizationPlot.Children)
                        if strcmp(app.VisualizationPlot.Children(ii).Tag,'3D_surface')
                            idxToRemove = ii; break;
                        end
                    end
                    delete(app.VisualizationPlot.Children(idxToRemove));

                    if app.segIsoFV_dirty || isempty(app.segIsoFV)
                        [xx,yy,zz] = meshgrid( ...
                            (1:size(app.segment,2))*app.pixdim(1), ...
                            (1:size(app.segment,1))*app.pixdim(2), ...
                            (1:size(app.segment,3))*app.pixdim(3));
                        app.segIsoFV       = isosurface(xx,yy,zz,smooth3(app.segment));
                        app.segIsoFV_dirty  = false;
                    end
                    app.vis3Dsurface = patch(app.VisualizationPlot, app.segIsoFV, ...
                        'FaceAlpha',surfAlpha,'FaceColor',surfColor,'EdgeColor','none', ...
                        'PickableParts','none','Tag','3D_surface');
                    app.is3DChanged = 0;
                else
                    app.vis3Dsurface.Visible = 'on';
                    app.vis3Dsurface.FaceColor = surfColor;
                    app.vis3Dsurface.FaceAlpha = surfAlpha;
                end
            else
                if ~isempty(app.vis3Dsurface) && isvalid(app.vis3Dsurface)
                    app.vis3Dsurface.Visible = 'off';
                end
            end

            if strcmp(surfSel,'segmentation surface')
                if isempty(app.vis3DSegsurface) || app.is3DSegChanged
                    app.vis3DSegsurface = []; idxToRemove = [];
                    for ii = 1:numel(app.VisualizationPlot.Children)
                        if strcmp(app.VisualizationPlot.Children(ii).Tag,'3D_seg_surface')
                            idxToRemove = ii; break;
                        end
                    end
                    delete(app.VisualizationPlot.Children(idxToRemove));

                    if app.visSegIsoFV_dirty || isempty(app.visSegIsoFV)
                        [xx,yy,zz] = meshgrid( ...
                            (1:size(currSeg,2))*app.pixdim(1), ...
                            (1:size(currSeg,1))*app.pixdim(2), ...
                            (1:size(currSeg,3))*app.pixdim(3));
                        app.visSegIsoFV       = isosurface(xx,yy,zz,smooth3(double(currSeg)));
                        app.visSegIsoFV_dirty = false;
                    end
                    app.vis3DSegsurface = patch(app.VisualizationPlot, app.visSegIsoFV, ...
                        'FaceAlpha',surfAlpha,'FaceColor',surfColor,'EdgeColor','none', ...
                        'PickableParts','none','Tag','3D_seg_surface');
                    app.is3DSegChanged = 0;
                else
                    app.vis3DSegsurface.Visible = 'on';
                    app.vis3DSegsurface.FaceColor = surfColor;
                    app.vis3DSegsurface.FaceAlpha = surfAlpha;
                end
            else
                if ~isempty(app.vis3DSegsurface) && isvalid(app.vis3DSegsurface)
                    app.vis3DSegsurface.Visible = 'off';
                end
            end

            switch app.VisTypeDropDown.Value
                case 'Vectors'
                    set(app.streamPatch,'Visible','off');
                    if ~isempty(app.pathlinePatch)
                        set(app.pathlinePatch,'Visible','off');
                    end
                    set(app.vectorPatch,'Visible','on');
                    viewVelocityVectors(app, currSeg, t);
                case 'Streamlines'
                    if ~isempty(app.sliceImg)
                        delete(app.sliceImg)
                        app.sliceImg = [];
                    end
                    if ~isempty(app.pathlinePatch)
                        set(app.pathlinePatch,'Visible','off');
                    end
                    set(app.vectorPatch,'Visible','off');
                    set(app.streamPatch,'Visible','on');
                    viewStreamlines(app, currSeg, t);
                case 'Pathlines'
                    if ~isempty(app.sliceImg)
                        delete(app.sliceImg)
                        app.sliceImg = [];
                    end
                    set(app.vectorPatch,'Visible','off');
                    set(app.streamPatch,'Visible','off');
                    viewPathlines(app, currSeg, t);
            end

            % Always finalise axis/camera in the full update so the scene
            % is correctly framed after any patch is created or toggled.
            % Skip during animation – limits are frozen by the animation loop.
            if ~app.isAnimating
                axis(app.VisualizationPlot, 'off', 'tight')
                app.VisualizationPlot.PickableParts = 'all';
                view(app.VisualizationPlot, [0 0 1]);
                daspect(app.VisualizationPlot, [1 1 1]);
                if ~(contains(app.VisOptionsDropDown.Value,'slice-wise'))
                    camorbit(app.VisualizationPlot, app.rotAngles2(2), app.rotAngles2(1), [1 1 0])
                    camroll(app.VisualizationPlot, app.rotAngles2(3));
                end
                if app.VisOptionsApp.view_orientation_checkbox.Value
                    app.oriAxis_VisPlt = app.drawOriAxis(app.VisualizationPlot);
                else
                    idxToRemove = [];
                    for ii = 1:numel(app.VisualizationPlot.Children)
                        if strcmp(app.VisualizationPlot.Children(ii).Tag,'ori_axis_widget')
                            idxToRemove = cat(1,idxToRemove,ii);
                        end
                    end
                    delete(app.VisualizationPlot.Children(idxToRemove));
                end
            end
            hold(app.VisualizationPlot, 'off');
            if ~app.isAnimating
                app.applyMapZoom();
            end
        end

        % -----------------------------------------------------------------
        % FAST PATH: called only when the timeframe changes.
        % Skips all appearance/geometry work (colormap, isosurfaces, camera,
        % colorbar, lights) – those are unchanged. Only updates the velocity
        % data shown on existing patch/image objects.
        % -----------------------------------------------------------------
        function updateVisualizationData(app)

            if strcmp(app.VisOptionsDropDown.Value,'None'), return, end     % viewer turned off

            t = app.TimeframeSpinner.Value;
            if t == 0, t = 1; end

            % If patches don't exist yet, fall back to the full update
            % which will also set up axis limits and camera correctly.
            if isempty(app.vectorPatch) && isempty(app.streamPatch) && isempty(app.pathlinePatch)
                updateVisualization(app);
                return;
            end

            currSeg = app.getCurrentSeg(app.cardiacFrame(t));

            switch app.VisTypeDropDown.Value
                case 'Streamlines'
                    if ~isempty(app.streamsOut)
                        alphas = [0.2 0.5 0.9];
                        firstRender = isempty(app.streamPatch) || app.isStreamsChanged.Value;
                        for k = 1:numel(app.streamPatch)
                            [X2,Y2,Z2,C2] = streamsToSurface( ...
                                app.streamsOut.Xb{k,t}, app.streamsOut.Yb{k,t}, ...
                                app.streamsOut.Zb{k,t}, app.streamsOut.Cb{k,t});
                            set(app.streamPatch(k), ...
                                'XData',X2,'YData',Y2,'ZData',Z2,'CData',C2, ...
                                'EdgeAlpha', alphas(k));
                        end
                        % On the first render the axis limits are not yet set —
                        % reset them so the patches are visible.
                        if firstRender && ~app.isAnimating
                            axis(app.VisualizationPlot, 'off', 'tight')
                            view(app.VisualizationPlot, [0 0 1]);
                            daspect(app.VisualizationPlot, [1 1 1]);
                            camorbit(app.VisualizationPlot, app.rotAngles2(2), app.rotAngles2(1), [1 1 0])
                            camroll(app.VisualizationPlot, app.rotAngles2(3));
                            app.applyCamPan(app.VisualizationPlot, app.mapPan.vis);
                        end
                    end

                case 'Pathlines'
                    % Timeframe spinner selects which time window to display
                    viewPathlines(app, currSeg, t);

                case 'Vectors'
                    % Recompute geometry for the new frame, update patch in-place.
                    viewVelocityVectors(app, currSeg, t);
            end
        end

        function viewVelocityVectors(app, currSeg, t)

            currV = app.v(:,:,:,:,t);

            subsample = round(app.VisOptionsApp.SubsampleSlider.Value);
            switch app.VisOptionsDropDown.Value  % the current vector vis state
                case 'slice-wise'   % slicewise vectors

                    % 1. Uniformly rotate the spatial volume, velocity vectors, and magnitude image
                    % This replaces the 3-step manual rot90 cascade and handles 3D vectors.
                    [currSeg, currV, currMAG] = app.rotateVol3D(currSeg, currV, app.MAG(:,:,:,t), app.rotAngles2);

                    % 2. Grab and clamp the current slice based on the NEW rotated Z-dimension
                    sl = app.SliceSpinner_2.Value;

                    if app.SliceSpinner_2.Limits(2) ~= size(currV,3)
                        app.SliceSpinner_2.Limits = [1 size(currV,3)];
                    end

                    % If the previous slice value is now out-of-bounds for the new view, reset to middle
                    if sl > size(currV,3)
                        sl = round(size(currV,3)/2);
                        app.SliceSpinner_2.Value = sl; % Update the UI so it doesn't get stuck
                    end

                    % 3. Extract the slice data and calculate velocity components
                    % Since rotateVol3D handled the view shift, dimension 3 is ALWAYS the correct slice axis now.
                    L = find(currSeg(1:subsample:end,1:subsample:end,sl));
                    vx = -currSeg(1:subsample:end,1:subsample:end,sl).*currV(1:subsample:end,1:subsample:end,sl,1)/10;
                    vy = -currSeg(1:subsample:end,1:subsample:end,sl).*currV(1:subsample:end,1:subsample:end,sl,2)/10;
                    vz = -currSeg(1:subsample:end,1:subsample:end,sl).*currV(1:subsample:end,1:subsample:end,sl,3)/10;

                    x_idx = 1:subsample:size(currSeg,2);
                    y_idx = 1:subsample:size(currSeg,1);

                    x_vec = (x_idx - size(currSeg,2)/2) * app.pixdim(1);
                    y_vec = (y_idx - size(currSeg,1)/2) * app.pixdim(2);

                    % Build the meshgrid
                    [xcoor_grid, ycoor_grid, zcoor_grid] = meshgrid(x_vec, y_vec, -5);
                    if ~isequal(app.pixdim(1),app.pixdim(2))
                        fprintf('WARNING: in-plane voxel sizes are not equal. This might lead to incorrect aspect ratios. Please contact Eric Schrauben/Bobby Runderkamp. \n')
                    end

                    % 5. Render the image
                    img = repmat(currMAG(:,:,sl),[1 1 3]);

                    x_bounds = [min(xcoor_grid(:)), max(xcoor_grid(:))];
                    y_bounds = [min(ycoor_grid(:)), max(ycoor_grid(:))];

                    app.VisualizationPlot.NextPlot = 'add';
                    if isempty(app.sliceImg)
                        app.sliceImg = imagesc(app.VisualizationPlot, x_bounds, y_bounds, img, [0.05 0.7]);
                    else
                        % Update BOTH the pixel data and the spatial location
                        set(app.sliceImg, 'CData', img, 'XData', x_bounds, 'YData', y_bounds);
                    end
                    %===================================================================================================
                case 'centerline contours' % contours from centerline
                    % sources: the planes of the contour points, or the saved vessels that are shown
                    % in the Vessels... window (they override the contour points)
                    src = visSources(app);
                    cc  = src.cc;
                    ptRange = src.pts;

                    if isempty(cc) || ~isfield(cc,'x') || isempty(cc.x)
                        % Fallback: contourCoords not yet populated (before first flow calc)
                        return;
                    end

                    % Use the plane coordinates already computed by params_timeResolved.
                    % x_full/y_full/z_full are [nBranch × planePixels] arrays in voxel indices.
                    % Clamp ptRange to valid branch indices.
                    ptRange(ptRange > size(cc.x,1)) = [];
                    ptRange(ptRange < 1) = [];
                    if isempty(ptRange), return; end

                    % Retrieve the stored plane geometry for selected points
                    nPlanePx = size(cc.x, 2);
                    Side     = cc.planeWidth * planeInterpVals();   % same factor as params_timeResolved
                    width    = Side*2+1;

                    L = []; xcoor_grid = []; ycoor_grid = []; zcoor_grid = [];
                    vx = []; vy = []; vz = [];
                    for ii = ptRange
                        % In contourCoords: .x = col positions, .y = row positions
                        % (opposite to variable names — confirmed empirically)
                        x_plane = double(cc.y(ii,:));   % rows
                        y_plane = double(cc.x(ii,:));   % cols
                        z_plane = double(cc.z(ii,:));   % slices

                        % arrows at the native voxel spacing (the plane pixels are
                        % planeInterpVals() times finer than the data)
                        seg_plane = cc.seg(ii,:);
                        maskPx = planeSeedPixels(seg_plane, cc.planeWidth, subsample);
                        if isempty(maskPx), continue; end

                        xcoor_grid = cat(1, xcoor_grid, x_plane(maskPx)' * app.pixdim(1));
                        ycoor_grid = cat(1, ycoor_grid, y_plane(maskPx)' * app.pixdim(2));
                        zcoor_grid = cat(1, zcoor_grid, z_plane(maskPx)' * app.pixdim(3));

                        xq = x_plane(maskPx)';   % rows
                        yq = y_plane(maskPx)';   % cols
                        zq = z_plane(maskPx)';   % slices
                        % interp3(V, col, row, slice)
                        vx = cat(1, vx, -interp3(currV(:,:,:,1)/10, xq, yq, zq, 'linear', 0));
                        vy = cat(1, vy, -interp3(currV(:,:,:,2)/10, xq, yq, zq, 'linear', 0));
                        vz = cat(1, vz, -interp3(currV(:,:,:,3)/10, xq, yq, zq, 'linear', 0));

                        L = cat(1, L, (1:length(maskPx))' + length(L));
                    end

                    L = 1:length(L);

                    % Draw planes if enabled (shared helper)
                    app.showContoursIfEnabled(ptRange);
                case 'segmentation'   % 3d vectors from the whole segmentation
                    [xcoor_grid,ycoor_grid,zcoor_grid] = meshgrid((1:subsample:size(currSeg,2))*app.pixdim(1),(1:subsample:size(currSeg,1))*app.pixdim(2), ...
                        (1:subsample:size(currSeg,3))*app.pixdim(3));
                    vx = -currSeg(1:subsample:end,1:subsample:end,1:subsample:end).*currV(1:subsample:end,1:subsample:end,1:subsample:end,1)/10;
                    vy = -currSeg(1:subsample:end,1:subsample:end,1:subsample:end).*currV(1:subsample:end,1:subsample:end,1:subsample:end,2)/10;
                    vz = -currSeg(1:subsample:end,1:subsample:end,1:subsample:end).*currV(1:subsample:end,1:subsample:end,1:subsample:end,3)/10;
                    L = find(currSeg(1:subsample:end,1:subsample:end,1:subsample:end));
            end

            vmagn = sqrt(vx.^2 + vy.^2 + vz.^2);

            % check to do smoothing of velocity field
            if mean(vmagn(find(vmagn))) < (app.VENC/10)/10
                vmagn = imgaussfilt3(vmagn,std(vmagn(:))/10);
            end

            c = [];
            % note the flipped vx and vy here
            a = [app.visParams.minQuiver, app.visParams.maxQuiver * max(vmagn(:))/100];
            [F,V,C]=quiver3Dpatch(xcoor_grid(L),ycoor_grid(L),zcoor_grid(L),-vy(L),-vx(L),-vz(L),c,a);

            if isempty(app.vectorPatch)
                app.vectorPatch = patch(app.VisualizationPlot,'Faces',F,'Vertices',V,'CData',C,'FaceColor','flat',...
                    'EdgeColor','none','FaceAlpha',0.75,'Tag','vector_patch');
                % First render – set up axis and camera
                axis(app.VisualizationPlot, 'off','tight')
                view(app.VisualizationPlot,[0 0 1]);
                daspect(app.VisualizationPlot,[1 1 1])
                if ~contains(app.VisOptionsDropDown.Value,'slice-wise')
                    camorbit(app.VisualizationPlot,app.rotAngles2(2),app.rotAngles2(1),[1 1 0])
                    camroll(app.VisualizationPlot,app.rotAngles2(3));
                end
            else
                % Data update only – reuse existing axes/camera state
                set(app.vectorPatch,'Faces',F,'Vertices',V,'CData',C,...
                    'FaceColor','flat','EdgeColor','none','FaceAlpha',0.75);
            end
            if ~app.isPlaying, uistack(app.vectorPatch,'top'); end   % no re-stacking per played frame
        end

        function viewStreamlines(app, currSeg, t)

            alphas = [0.2 0.5 0.9]; nbins = length(alphas);

            % Step 1: recalculate streamlines if needed (vis type change, param change etc.)
            if app.isStreamsChanged.Value || isempty(app.streamsOut)

                % Always delete ALL existing streamline surface objects first
                % so we never try to set() them with a differently-sized matrix.
                toDelete = findall(app.VisualizationPlot, 'Tag', 'streamline_patch1', ...
                    '-or','Tag','streamline_patch2','-or','Tag','streamline_patch3');
                delete(toDelete);
                app.streamPatch = [];

                src = visSources(app);              % contour points, or the saved vessels that are shown
                ptsStr = app.VisOptionsApp.VisPts.Value;
                if src.vessels, ptsStr = mat2str(src.pts); end
                app.streamsOut = calculateStreamlines(currSeg, app.v, ...
                    round(app.VisOptionsApp.SubsampleSlider.Value), app.pixdim, ...
                    app.visParams.minQuiver, app.visParams.maxVel, ...
                    app.VisOptionsDropDown.Value, ...
                    ptsStr, src.cc);

                % Every frame keeps its own length: set() with all four data
                % arrays at once may change the size of a surface, and padding
                % every frame to the longest one made each redraw send (and
                % draw) far more data than needed. Only force column vectors.
                [nbins_out, nframes_out] = size(app.streamsOut.Xb);
                for k = 1:nbins_out
                    for tt = 1:nframes_out
                        app.streamsOut.Xb{k,tt} = app.streamsOut.Xb{k,tt}(:);
                        app.streamsOut.Yb{k,tt} = app.streamsOut.Yb{k,tt}(:);
                        app.streamsOut.Zb{k,tt} = app.streamsOut.Zb{k,tt}(:);
                        app.streamsOut.Cb{k,tt} = app.streamsOut.Cb{k,tt}(:);
                    end
                end
                app.isStreamsChanged.Value = 0;
            end

            % Step 2: create surface objects if they don't exist yet
            ptRange_vis = str2num(app.VisOptionsApp.VisPts.Value);
            if isempty(app.streamPatch)
                for k = 1:nbins
                    [X2,Y2,Z2,C2] = streamsToSurface( ...
                        app.streamsOut.Xb{k,t}, app.streamsOut.Yb{k,t}, ...
                        app.streamsOut.Zb{k,t}, app.streamsOut.Cb{k,t});
                    app.streamPatch(k) = surface(app.VisualizationPlot, ...
                        X2, Y2, Z2, C2, ...
                        'EdgeColor','interp','FaceColor','none', ...
                        'EdgeAlpha', alphas(k), ...
                        'Tag', sprintf('streamline_patch%i',k));
                end
            else
                % Step 3: surfaces exist and are correctly sized — swap data only
                for k = 1:nbins
                    [X2,Y2,Z2,C2] = streamsToSurface( ...
                        app.streamsOut.Xb{k,t}, app.streamsOut.Yb{k,t}, ...
                        app.streamsOut.Zb{k,t}, app.streamsOut.Cb{k,t});
                    set(app.streamPatch(k),'XData',X2,'YData',Y2,'ZData',Z2,'CData',C2);
                end
            end
            if ~app.isPlaying, uistack(app.streamPatch,'top'); end   % no re-stacking per played frame
            app.showContoursIfEnabled(ptRange_vis);
        end

        % -----------------------------------------------------------------
        % PATHLINE VISUALIZATION
        % Pathlines trace particle trajectories through time using a
        % vectorised RK4 integration through a 4D velocity field (periodic in
        % time). Particles are emitted from centerline contour seed points at
        % one or several cardiac frames ("release frame") and tracked for
        % "path length" seconds (blank = one cardiac cycle; may be longer, the
        % flow then repeats). "interp x" upsamples the velocity field in time
        % AND gives x times as many time frames (windows of dt/x). The
        % timeframe spinner selects how many windows of the trails are shown
        % (it runs past nframes with interp > 1 or trails longer than one cycle).
        % -----------------------------------------------------------------
        function viewPathlines(app, currSeg, t)

            % --- (Re)calculate if needed --------------------------------
            if app.isPathlinesChanged.Value || isempty(app.pathlinesOut)

                % Clean up old patch objects
                if ~isempty(app.pathlinePatch)
                    try; delete(app.pathlinePatch); catch; end
                    app.pathlinePatch = [];
                end

                % Get seed points from centerline contours (same logic as
                % calculateStreamlines / viewVelocityVectors)
                % (the saved vessels that are shown in the Vessels... window override the contour points)
                src      = visSources(app);
                cc       = src.cc;
                ptRange  = src.pts;
                subsample = round(app.VisOptionsApp.SubsampleSlider.Value);

                startX = []; startY = []; startZ = [];
                ptRange(ptRange > size(cc.x,1)) = [];
                ptRange(ptRange < 1) = [];
                for ii = ptRange
                    x_plane = double(cc.y(ii,:));   % rows
                    y_plane = double(cc.x(ii,:));   % cols
                    z_plane = double(cc.z(ii,:));   % slices

                    seg_plane = cc.seg(ii,:);
                    maskPx = find(seg_plane > 0.5);
                    if isempty(maskPx), continue; end
                    maskPx = maskPx(1:subsample:end);

                    startX = cat(1, startX, x_plane(maskPx)' * app.pixdim(1));
                    startY = cat(1, startY, y_plane(maskPx)' * app.pixdim(2));
                    startZ = cat(1, startZ, z_plane(maskPx)' * app.pixdim(3));
                end

                if isempty(startX)
                    warning('viewPathlines: no valid seed points found.');
                    return
                end

                % start_points: N×3 in [x y z] = [row col slice] * pixdim
                % NOTE: ndgrid convention swaps x↔y vs meshgrid — kept
                % consistent with pathline_testing.m (startY, startX, startZ)
                start_points = [startY, startX, startZ];

                % Temporal interpolation factor (1 = off): the 4D velocity
                % field is upsampled in time before the interpolants are built.
                tFac = 1;
                try
                    tf = str2double(app.VisOptionsApp.PathlineTimeInterpEditField.Value);
                    if isfinite(tf) && tf >= 1, tFac = min(round(tf), 4); end
                catch
                end

                % Build 4D interpolants (cached — only recompute when invalidated
                % or when the temporal interpolation factor changed)
                if ~isempty(app.pathlineInterp) && ...
                        (~isfield(app.pathlineInterp,'timeFactor') || app.pathlineInterp.timeFactor ~= tFac)
                    app.pathlineInterp = [];
                end
                if isempty(app.pathlineInterp)
                    hWait = waitbar(0, 'Building 4D velocity interpolants...');
                    nx = size(currSeg,1); ny = size(currSeg,2); nz = size(currSeg,3);
                    dtSec = app.timeres/1000;
                    % PERIODIC time axis: frame f at (f-1)*dt, frame 1 repeated at
                    % nframes*dt, so particles can run on into the next cycle.
                    xg = (1:nx) * app.pixdim(1);
                    yg = (1:ny) * app.pixdim(2);
                    zg = (1:nz) * app.pixdim(3);
                    tg = (0:app.nframes*tFac) * (dtSec/tFac);
                    for comp = 1:3
                        Vc = reshape(app.v(:,:,:,comp,:), nx, ny, nz, app.nframes);
                        Vc = upsampleVelocityTime(Vc, tFac);    % also closes the cycle (frame 1 repeated)
                        fn = {'U','V','W'};
                        app.pathlineInterp.(fn{comp}) = griddedInterpolant({xg,yg,zg,tg}, Vc, 'linear');
                        clear Vc
                        if ishandle(hWait), waitbar(comp/4, hWait); end
                    end
                    app.pathlineInterp.timeFactor = tFac;
                    smoothMask = smooth3(double(currSeg));

                    % Close open vessel ends (inlet/outlet planes where the
                    % segmentation has no wall cap).
                    %
                    % We dilate the binary mask isotropically by 1 voxel — this
                    % adds a thin shell around the ENTIRE vessel including the
                    % open ends. Taking the union with the original gives a fully
                    % closed mask. Only the newly added voxels (the caps) matter
                    % because the existing walls are already in smoothMask.
                    %
                    % This works for any vessel orientation (axial, oblique, etc.)
                    % because it closes faces in all three dimensions uniformly.
                    se3d        = strel('sphere', 1);
                    dilatedSeg  = imdilate(logical(currSeg), se3d);
                    endCaps     = smooth3(double(dilatedSeg & ~logical(currSeg)));
                    smoothMask  = min(smoothMask + endCaps * 0.6, 1);
                    % The 0.6 factor ensures the cap crosses the 0.5 boundary
                    % threshold used in maskBoundaryEvent while staying below 1.

                    app.pathlineInterp.mask = griddedInterpolant({xg,yg,zg}, smoothMask, 'linear');
                    % Store volume bounds so the integrator can stop particles
                    % that reach the edge of the image volume (cropped or not).
                    app.pathlineInterp.bounds = [ ...
                        xg(1), xg(end); ...   % [xMin, xMax]
                        yg(1), yg(end); ...   % [yMin, yMax]
                        zg(1), zg(end)];      % [zMin, zMax]
                    if ishandle(hWait), close(hWait); end
                end

                % Read user-specified pathline parameters from VisOptionsDialog
                pathLenVal = str2double(app.VisOptionsApp.PathlineLengthEditField.Value);
                if isnan(pathLenVal) || pathLenVal <= 0
                    pathLenSec = [];   % empty = track for one full cardiac cycle (values > 1 cycle are fine)
                else
                    pathLenSec = pathLenVal;
                end

                % Release frames: a single frame, a list or a range ("1", "1 8 15",
                % "1:7:21"). Blank = a release at every frame.
                releaseFrame = 1;
                relStr = strtrim(app.VisOptionsApp.PathlineReleaseEditField.Value);
                if isempty(relStr)
                    releaseFrame = 1:app.nframes;
                else
                    try
                        rv = str2num(relStr); %#ok<ST2NM>
                        rv = round(rv(isfinite(rv) & rv >= 1));
                        if ~isempty(rv)
                            releaseFrame = unique(min(rv(:)', app.nframes));
                        end
                    catch
                        releaseFrame = 1;
                    end
                end

                % Many releases x many seeds can be very slow / memory hungry
                nParticles = size(start_points,1) * numel(releaseFrame);
                if nParticles > 60000
                    choice = uiconfirm(app.FlowProcessingUIFigure, ...
                        sprintf(['%d particles (%d seeds x %d release frames) will be tracked. ' ...
                                 'This can take a long time and a lot of memory.\n\n' ...
                                 'Tip: raise the Subsample value or use fewer release frames.'], ...
                                 nParticles, size(start_points,1), numel(releaseFrame)), ...
                        'Many pathlines', 'Options', {'Continue','Release at first frame only'}, ...
                        'DefaultOption', 2, 'CancelOption', 2);
                    if strcmp(choice, 'Release at first frame only')
                        releaseFrame = releaseFrame(1);
                    end
                end

                % ODE integration
                app.pathlinesOut = calculatePathlines( ...
                    start_points, app.nframes, app.timeres, ...
                    app.pathlineInterp, app.visParams.minVel, app.visParams.maxVel, ...
                    pathLenSec, releaseFrame);

                app.pathlineRender = [];     % flattened display arrays are rebuilt lazily
                app.isPathlinesChanged.Value = 0;
            end

            % --- Render: trail accumulated up to timeframe t ---------------
            % The spinner value selects how many integration windows of the
            % trail are shown. Every window's segments are NaN-separated, so
            % the display for frame t is simply a PREFIX of a window-ordered
            % array. That array is built once per calculation and a single
            % surface object is updated in place (no per-frame object
            % creation or concatenation) so the frame can change in real time.
            if isempty(app.pathlinesOut) || isempty(app.pathlinesOut.dataStore)
                return
            end

            if isempty(app.pathlineRender)
                app.buildPathlineRender();
            end
            % the timeframe spinner runs over all windows when the trails last
            % longer than one cardiac cycle
            app.setTimeframeMax(max(app.nframes * app.pathlinesOut.timeFactor, size(app.pathlinesOut.dataStore,1)));
            R     = app.pathlineRender;
            nShow = min(t, numel(R.offset)-1);
            nPts  = R.offset(nShow+1);
            if nPts == 0
                Xs = NaN; Ys = NaN; Zs = NaN; Cs = NaN;      % nothing to show yet
            else
                Xs = R.X(1:nPts); Ys = R.Y(1:nPts);
                Zs = R.Z(1:nPts); Cs = R.C(1:nPts);
            end
            [X2,Y2,Z2,C2] = streamsToSurface(Xs, Ys, Zs, Cs);

            if isempty(app.pathlinePatch) || ~all(isvalid(app.pathlinePatch))
                app.pathlinePatch = surface(app.VisualizationPlot, ...
                    X2, Y2, Z2, C2, ...
                    'EdgeColor', 'interp', ...
                    'FaceColor', 'none', ...
                    'EdgeAlpha', 0.75, ...
                    'LineWidth', 0.75, ...
                    'PickableParts', 'none', ...
                    'Tag', 'pathline_patch');
                uistack(app.pathlinePatch, 'top');
            else
                % one set() call so the data size can change between frames
                set(app.pathlinePatch, 'XData',X2, 'YData',Y2, 'ZData',Z2, ...
                    'CData',C2, 'Visible','on');
                if ~app.isPlaying
                    uistack(app.pathlinePatch, 'top');
                end
            end
            clim(app.VisualizationPlot, [app.visParams.minVel, app.visParams.maxVel]);

            ptRange_pl = str2num(app.VisOptionsApp.VisPts.Value);
            app.showContoursIfEnabled(ptRange_pl);
        end

        % -----------------------------------------------------------------
        % HELPER: flatten pathlinesOut.dataStore (nWindows x nParticles) into
        % window-ordered NaN-separated column vectors, with offset(k+1) = number
        % of points belonging to windows 1..k. Built once per calculation.
        % -----------------------------------------------------------------
        function buildPathlineRender(app)
            ds = app.pathlinesOut.dataStore;
            nWin = size(ds, 1);
            Xc = cell(nWin,1); Yc = cell(nWin,1);
            Zc = cell(nWin,1); Cc = cell(nWin,1);
            offset = zeros(nWin+1, 1);
            for k = 1:nWin
                row = ds(k,:);
                row = row(~cellfun(@isempty, row));
                if isempty(row)
                    Xc{k} = zeros(0,1); Yc{k} = zeros(0,1);
                    Zc{k} = zeros(0,1); Cc{k} = zeros(0,1);
                else
                    % coords columns: [x y z] of the ODE grid; the viewer's
                    % axes use (col 2, col 1, col 3) – as in the original code
                    Xc{k} = cell2mat(cellfun(@(d) [d.coords(:,2); NaN], row(:), 'UniformOutput', false));
                    Yc{k} = cell2mat(cellfun(@(d) [d.coords(:,1); NaN], row(:), 'UniformOutput', false));
                    Zc{k} = cell2mat(cellfun(@(d) [d.coords(:,3); NaN], row(:), 'UniformOutput', false));
                    Cc{k} = cell2mat(cellfun(@(d) [d.vel(:);        NaN], row(:), 'UniformOutput', false));
                end
                offset(k+1) = offset(k) + numel(Xc{k});
            end
            app.pathlineRender = struct( ...
                'X', vertcat(Xc{:}), 'Y', vertcat(Yc{:}), ...
                'Z', vertcat(Zc{:}), 'C', vertcat(Cc{:}), 'offset', offset);
        end

        % -----------------------------------------------------------------
        % SHARED HELPER: draw contour planes on VisualizationPlot when the
        % show_planes_checkbox is checked. Called from viewVelocityVectors,
        % viewStreamlines, and viewPathlines.
        % -----------------------------------------------------------------
        function src = visSources(app)
            % Sources of the vectors / streamlines / pathlines of the Maps tab ('centerline contours'):
            % the planes of the contour points (VisPts), or, when saved vessels are ticked in the
            % Vessels... window, the planes of those vessels, which override the contour points.
            %   src.cc       plane coordinates and masks in the form of app.contourCoords (x, y, z, seg, planeWidth)
            %   src.pts      rows of src.cc to use
            %   src.vessels  true when the saved vessels are the sources
            %   src.centers, src.tangents, src.names   centre ([row col slice]), normal and name of those vessels
            src = struct('cc', app.contourCoords, 'pts', [], 'vessels', false, ...
                'centers', [], 'tangents', [], 'names', {{}});
            vs = app.savedVessels;
            chk = [];
            if ~isempty(vs)
                chk = find([vs.show]);
                ok  = arrayfun(@(k) ~isempty(vs(k).mask) && numel(vs(k).center) == 3 && numel(vs(k).T) == 3, chk);
                chk = chk(ok);
            end
            if isempty(chk)
                try src.pts = str2num(app.VisOptionsApp.VisPts.Value); catch, end %#ok<ST2NM>
                return
            end
            n  = numel(chk);
            Wm = max(arrayfun(@(k) size(vs(k).mask, 1), chk));          % planes of different width: centre them
            cc = struct('x', zeros(n, Wm^2, 'single'), 'y', zeros(n, Wm^2, 'single'), ...
                'z', zeros(n, Wm^2, 'single'), 'seg', zeros(n, Wm^2), ...
                'planeWidth', (Wm - 1)/2/planeInterpVals());
            for j = 1:n
                v  = vs(chk(j));
                W  = size(v.mask, 1);
                off = (Wm - W)/2;
                ix = min(max((1:Wm) - off, 1), W);
                Xr = double(v.Xr(ix, ix));  Yc = double(v.Yc(ix, ix));  Zs = double(v.Zs(ix, ix));
                M  = zeros(Wm);
                M(off+1:off+W, off+1:off+W) = double(v.mask(:,:,1));    % frame 1, as app.contours(:,:,1)
                cc.x(j,:) = Xr(:)';          % row positions (dim 1), as in app.contourCoords
                cc.y(j,:) = Yc(:)';          % column positions (dim 2)
                cc.z(j,:) = Zs(:)';          % slice positions (dim 3)
                cc.seg(j,:) = M(:)';
                src.centers(j,:)  = double(v.center(:)');
                src.tangents(j,:) = double(v.T(:)');
                src.names{j} = v.name;
            end
            src.cc = cc;
            src.pts = 1:n;
            src.vessels = true;
        end

        function tf = visOptionsOpen(app)
            % true when the vis options dialog exists (it is created with the first flow data)
            tf = false;
            try
                tf = ~isempty(app.VisOptionsApp) && ishandle(app.VisOptionsApp.VisPts);
            catch
            end
        end

        function updateVisSourcesUI(app)
            % the contour points field of the vis options dialog is overridden by the shown saved vessels
            if ~visOptionsOpen(app), return, end
            try
                src = visSources(app);
                if src.vessels
                    app.VisOptionsApp.VisPts_Label.Text = sprintf('saved vessels\n[%d shown]', numel(src.pts));
                    app.VisOptionsApp.VisPts.Enable = 'off';
                    app.VisOptionsApp.VisPts.Tooltip = {'The saved vessels that are ticked in the Vessels... window (Flow tab)'; 'are the sources instead of these contour points'};
                else
                    app.VisOptionsApp.VisPts_Label.Text = sprintf('contour points\n[1:%i]', length(app.branchActual));
                    app.VisOptionsApp.VisPts.Tooltip = '';
                    if strcmp(app.VisOptionsDropDown.Value, 'centerline contours')
                        app.VisOptionsApp.VisPts.Enable = 'on';
                    end
                end
            catch
            end
        end

        function onVesselSourcesChanged(app)
            % the saved vessels that are shown changed: they are the sources of the Maps tab visualization
            app.isStreamsChanged.Value   = 1;
            app.isPathlinesChanged.Value = 1;
            updateVisSourcesUI(app);
            if isempty(app.flowPulsatile_vol) || ~visOptionsOpen(app), return, end
            if ~strcmp(app.VisOptionsDropDown.Value, 'centerline contours'), return, end
            if strcmp(app.TabGroup.SelectedTab.Title, 'Maps')
                try
                    updateVisualization(app);
                catch ME
                    warning('Maps tab visualization: %s', ME.message);
                end
            else
                app.visSourcesDirty = true;         % redraw when the Maps tab is opened
            end
        end

        % Selection changed function: TabGroup
        function TabGroupSelectionChanged(app, ~)
            if app.visSourcesDirty && strcmp(app.TabGroup.SelectedTab.Title, 'Maps')
                app.visSourcesDirty = false;
                try
                    updateVisualization(app);
                catch ME
                    warning('Maps tab visualization: %s', ME.message);
                end
            end
        end

        function showContoursIfEnabled(app, ptRange)
            if ~app.VisOptionsApp.show_planes_checkbox.Value
                delete(findobj(app.VisualizationPlot,'Tag','vis_plane'));
                app.visPlaneKey = [];
                return;
            end
            src = visSources(app);
            if src.vessels
                % saved vessels that are shown: their own planes
                ptRange = src.pts;
                pw      = round(max(1, src.cc.planeWidth)*mean(app.pixdim));
                b_mm    = src.centers .* app.pixdim(:)';
                tv_sub  = src.tangents;
            else
                if isempty(app.contourCoords) || ~isfield(app.contourCoords,'x') || ...
                        isempty(app.contourCoords.x) || isempty(app.vesselTangent)
                    return;
                end
                ptRange(ptRange > min(size(app.vesselTangent,1), size(app.branchActual,1))) = [];
                ptRange(ptRange < 1) = [];
                if isempty(ptRange), return; end
                pw     = round(max(1, app.contourCoords.planeWidth)*mean(app.pixdim));
                b_mm   = app.branchActual(ptRange,:) .* app.pixdim(:)';
                tv_sub = app.vesselTangent(ptRange,:);
            end
            planeColor = 'k';
            if mean(visColor(app.VisOptionsApp.backgroundDropDown.Value)) < 0.6   % dark / mid backgrounds
                planeColor = 'w';
            end
            % The planes do not depend on the time frame: when playing / stepping
            % through frames keep the ones already drawn. updateVisualization
            % clears the key so the full redraw always rebuilds them.
            planeKey = [double(ptRange(:))', pw, double(planeColor), sum(b_mm(:)), sum(tv_sub(:))];
            if isequal(app.visPlaneKey, planeKey) && ...
                    ~isempty(findobj(app.VisualizationPlot,'Tag','vis_plane'))
                return;
            end
            app.visPlaneKey = planeKey;
            delete(findobj(app.VisualizationPlot,'Tag','vis_plane'));
            hold(app.VisualizationPlot,'on');
            viewPlanesIn3D(app.VisualizationPlot, tv_sub, pw, b_mm, 1, planeColor);
            newObjs = findobj(app.VisualizationPlot,'Type','patch', ...
                '-not','Tag','vector_patch','-not','Tag','streamline_patch1', ...
                '-not','Tag','streamline_patch2','-not','Tag','streamline_patch3', ...
                '-not','Tag','3D_surface','-not','Tag','3D_seg_surface');
            set(newObjs,'Tag','vis_plane');
            hold(app.VisualizationPlot,'off');
        end
        % ang = [pitch, yaw, roll] matching original rotAngles2 convention.
        % -----------------------------------------------------------------
        function [seg_r, V_r, mag_r] = rotateVol3D(app, seg, V, mag, ang) %#ok<INUSL>
            % Rotate seg
            tmp   = imrotate3(seg,  ang(2), [0 -1 0], 'nearest');
            tmp   = imrotate3(tmp,  ang(1), [-1 0 0], 'nearest');
            seg_r = imrotate3(tmp,  ang(3), [0  0 1], 'nearest');

            % 1. Rotate each velocity component spatially
            % This moves the voxels to their new 3D positions
            nComp = size(V, 4);
            V_r   = [];
            for f = 1:nComp
                tmp      = imrotate3(V(:,:,:,f), ang(2), [0 -1 0], 'nearest');
                tmp      = imrotate3(tmp,        ang(1), [-1 0 0], 'nearest');
                Vf_r  = imrotate3(tmp,        ang(3), [0  0 1], 'nearest');
                if isempty(V_r)
                    V_r = zeros([size(Vf_r), nComp], 'like', V);
                end
                V_r(:,:,:,f) = Vf_r;
            end

            % 2. Mathematical Vector Rotation
            % Construct individual rotation matrices matching the imrotate3 steps.

            % Step A: Rotate around [0 1 0] by ang(2)
            Ry = [cosd(ang(2)),  0, sind(ang(2)); ...
                0,             1,  0;            ...
                -sind(ang(2)),  0,  cosd(ang(2))];

            % Step B: Rotate around [1 0 0] by ang(1)
            Rx = [1,  0,             0;            ...
                0,  cosd(ang(1)),  -sind(ang(1)); ...
                0, sind(ang(1)),  cosd(ang(1))];

            % Step C: Rotate around [0 0 1] by ang(3) -> standard positive Z-axis rotation
            Rz = [cosd(ang(3)), -sind(ang(3)),  0; ...
                sind(ang(3)),  cosd(ang(3)),  0; ...
                0,             0,             1];

            % Combine matrices in sequential order (Y first, then X, then Z)
            R = Rz * Rx * Ry;

            % CRITICAL FIX: Extract components in true Cartesian order [Vx; Vy; Vz]
            % Channel 1 is Vy, Channel 2 is Vx, Channel 3 is Vz
            Vx_flat = reshape(V_r(:,:,:,2), [], 1);
            Vy_flat = reshape(V_r(:,:,:,1), [], 1);
            Vz_flat = reshape(V_r(:,:,:,3), [], 1);

            V_flat = [Vx_flat, Vy_flat, Vz_flat].'; % Unified 3 x N matrix

            % Perform the matrix multiplication to re-orient the arrows correctly
            V_rot_flat = R * V_flat;

            % Reassign back to V_r matching the layout (Ch1=Vy, Ch2=Vx, Ch3=Vz)
            sz_xyz = size(V_r(:,:,:,1));
            V_r(:,:,:,2) = reshape(V_rot_flat(1,:), sz_xyz); % Rotated Vx -> Channel 2
            V_r(:,:,:,1) = reshape(V_rot_flat(2,:), sz_xyz); % Rotated Vy -> Channel 1
            V_r(:,:,:,3) = reshape(V_rot_flat(3,:), sz_xyz); % Rotated Vz -> Channel 3

            % Rotate MAG
            tmp   = imrotate3(mag,  ang(2), [0 -1 0], 'nearest');
            tmp   = imrotate3(tmp,  ang(1), [-1 0 0], 'nearest');
            mag_r = imrotate3(tmp,  ang(3), [0  0 1], 'nearest');
        end


        function [outImg, outVol, idx_currSeg] = viewMap(app)
            cla(app.MapPlot);
            colorbar(app.MapPlot,'off');
            if ~contains(app.MapType.Value,'None')
                isWSS = 0;
                t = app.cardiacFrame();
                currSeg = app.getCurrentSeg(t);

                isWSS = strcmp(app.MapType.Value,'wall shear stress');
                isSliceWise = contains(app.VisOptionsDropDown.Value,'slice-wise');
                if isSliceWise
                    % grab current slice, limits already correctly set in
                    % viewVelocityVectors above
                    sl = app.SliceSpinner_2.Value; %#ok<NASGU>
                end

                % The rotated / masked map volume (all frames) is expensive and
                % only changes when the data, rotation, mask or map type change:
                % it is cached (getMapVolume). WSS needs no volume at all.
                if isWSS
                    currSeg = app.getCurrentSeg(t);
                else
                    [outVol, currSeg] = app.getMapVolume(t);
                end

                switch app.MapType.Value
                    case 'wall shear stress'
                        isWSS = 1;
                        if length(app.WSS_matrix) == 1
                            WSS = app.WSS_matrix{1};
                            faces = app.F_matrix{1};
                            verts = app.V_matrix{1};
                        else
                            t2 = app.cardiacFrame();
                            WSS = app.WSS_matrix{t2};
                            faces = app.F_matrix{t2};
                            verts = app.V_matrix{t2};
                        end
                        WSS_magnitude = sqrt(WSS(:,1).^2 + WSS(:,2).^2 + WSS(:,3).^2);
                        outVol = WSS_magnitude;
                        outImg = [];
                        scaletmp = [0 4];
                        cBarString = 'WSS (Pa)';

                    case 'peak velocity'
                        scaletmp = [0 round(app.VENC/10)];
                        cBarString = 'peak velocity (cm/s)';
                    case 'mean velocity'
                        scaletmp = [0 round(app.VENC/50)];
                        cBarString = 'mean velocity (cm/s)';
                    case 'kinetic energy'
                        scaletmp = [0 20];
                        cBarString = 'KE (\muJ)';
                    case 'energy loss'
                        scaletmp = [-0.001 4];
                        cBarString = 'EL (mW)';
                    case 'vorticity'
                        scaletmp = [0 250];
                        cBarString = 'vorticity (rad)';
                end

                if ~visOptionsOpen(app)
                    scale = scaletmp;
                    backgroundC = [1 1 1];
                    axisText = [0 0 0];
                    cmap = 'jet(256)';
                    cbarLoc = 'lower-left';
                else
                    scale = [app.visParams.minMap, app.visParams.maxMap];
                    backgroundC = visColor(app.VisOptionsApp.backgroundDropDown_2.Value);
                    axisText    = visColor(app.VisOptionsApp.TextcolorDropDown_2.Value);
                    if contains(app.VisOptionsApp.ColormapDropDown_2.Value,'inverse')
                        cmap = feval(erase(app.VisOptionsApp.ColormapDropDown_2.Value,'inverse '), 256);
                        cmap = flip(cmap,1);
                    else
                        cmap = feval(app.VisOptionsApp.ColormapDropDown_2.Value, 256);
                    end
                    cbarLoc = app.VisOptionsApp.LocationDropDown_2.Value;
                end
                cmap(1,:) = backgroundC;

                % the plotting
                if isWSS
                    patch(app.MapPlot,'Faces',faces,'Vertices',verts,'EdgeColor','none', 'FaceVertexCData',WSS_magnitude,'FaceColor','interp','FaceAlpha',1,'Tag','map_wss');
                else
                    [outImg, xr, yr] = app.projectMapImage(outVol, currSeg, t);
                    hImg = imagesc(app.MapPlot, xr, yr, outImg);
                    hImg.AlphaData = double(~isnan(outImg));    % pixels outside the segmentation: transparent (axes colour)
                    hImg.Tag = 'map_img';
                end

                clim(app.MapPlot, scale);
                colormap(app.MapPlot,cmap)
                cbar = colorbar(app.MapPlot);
                app.MapGroup.BackgroundColor = backgroundC;
                app.MapGroup.ForegroundColor = axisText;
                app.MapPlot.Color = backgroundC;        % NaN pixels (outside the segmentation) show the axes colour
                if isSliceWise && contains(app.MapType.Value,'velocity')
                    cBarString = 'velocity cm/s';
                end
                set(get(cbar,'xlabel'),'string',cBarString,'Color',axisText);
                set(cbar,'FontSize',13,'color',axisText,'Location','west');
                % change cbar size to fit in corner
                pos = get(cbar,'position');
                switch cbarLoc
                    case 'lower-left'
                        pos = [0.01 0.02 pos(3) 0.2];
                    case 'mid-left'
                        pos = [0.01 0.41 pos(3) 0.2];
                    case 'upper-left'
                        pos = [0.01 0.78 pos(3) 0.2];
                    case 'lower-right'
                        pos = [0.99-pos(3) 0.02 pos(3) 0.2];
                    case 'mid-right'
                        pos = [0.99-pos(3) 0.41 pos(3) 0.2];
                    case 'upper-right'
                        pos = [0.99-pos(3) 0.78 pos(3) 0.2];
                end
                set(cbar,'position',pos);

                % make it look good
                axis(app.MapPlot, 'off','tight')
                view(app.MapPlot, [0 0 1]);
                daspect(app.MapPlot,[1 1 1])
                idx_currSeg = find(currSeg);
                if isWSS
                    % update view angle
                    camorbit(app.MapPlot,app.rotAngles2(2),app.rotAngles2(1),[1 1 0])
                    camroll(app.MapPlot,app.rotAngles2(3))
                    idx_currSeg = 1:length(WSS_magnitude);
                end

                app.applyMapZoom();     % keep the zoom shared with the visualization plot
            end
        end

        % -----------------------------------------------------------------
        % MAP VOLUME CACHE. The map (all frames, rotated, masked) is expensive:
        % it rotates every frame's velocity volume. It only depends on the
        % map type, rotation, mask, erosion and the velocity data, so it is
        % computed once and reused for every frame / appearance change.
        % (The cache is also cleared when the Maps tab is entered and when a
        % velocity component is flipped.)
        % -----------------------------------------------------------------
        function key = mapCacheKey(app, t)
            currSeg0 = app.getCurrentSeg(t);
            sl = unique(round([1 size(app.v,3)/2 size(app.v,3)]));
            tKey = 0;
            if app.isTimeResolvedSeg, tKey = t; end
            key = {app.MapType.Value, contains(app.MapTime.Value,'resolved'), app.rotAngles2, ...
                logical(app.VisOptionsApp.mask_erosion_checkbox.Value), ...
                size(app.v), app.pixdim, [nnz(currSeg0), sum(double(find(currSeg0)))], ...
                double(squeeze(sum(app.v(:,:,sl,:,:), [1 2 3 5])))', tKey};
        end

        % frames (optional): frame numbers to compute. Default = all frames
        % (cached). A subset (e.g. just frame t) is computed directly, without
        % cache: the returned outVol then has numel(frames) frames.
        function [outVol, currSeg] = getMapVolume(app, t, frames)
            allFrames = (nargin < 3);
            if allFrames
                frames = 1:size(app.v,5);
                key = app.mapCacheKey(t);
                if ~isempty(app.mapCache) && isequaln(app.mapCache.key, key)
                    outVol  = app.mapCache.outVol;
                    currSeg = app.mapCache.currSeg;
                    return
                end
            end
            currSeg = app.getCurrentSeg(t);
            % Rotate using the full segment volume (same size as app.v) so
            % imrotate3 output sizes are consistent. Apply currSeg mask afterward.
            [seg_rot, currV_rot, ~] = app.rotateVol3D(app.segment, app.v(:,:,:,:,1)/10, app.MAG(:,:,:,1), app.rotAngles2);

            % Rotate currSeg separately (may be smaller if from aorta_seg)
            tmpSeg  = imrotate3(double(currSeg), app.rotAngles2(2), [0 -1 0], 'nearest');
            tmpSeg  = imrotate3(tmpSeg,          app.rotAngles2(1), [-1 0 0], 'nearest');
            currSeg = logical(imrotate3(tmpSeg,  app.rotAngles2(3), [0  0 1], 'nearest'));

            % Pad or crop currSeg to match rotated full-volume size if needed
            sz_full = size(seg_rot);
            sz_seg  = size(currSeg);
            if ~isequal(sz_full, sz_seg)
                tmp = false(sz_full);
                r = min(sz_full(1),sz_seg(1)); c = min(sz_full(2),sz_seg(2)); s = min(sz_full(3),sz_seg(3));
                tmp(1:r,1:c,1:s) = currSeg(1:r,1:c,1:s);
                currSeg = tmp;
            end

            % grab current velocity (all frames, already divided by 10 for units)
            if contains(app.MapTime.Value,'resolved')
                currV = zeros([sz_full, 3, numel(frames)], 'like', app.v);
                for kk = 1:numel(frames)
                    [~, currV_tt, ~] = app.rotateVol3D(app.segment, app.v(:,:,:,:,frames(kk))/10, app.MAG(:,:,:,1), app.rotAngles2);
                    currV(:,:,:,:,kk) = currV_tt;
                end
            else
                currV = repmat(currV_rot,[1 1 1 1 size(app.v,5)]);
            end

            vx = currSeg.*currV(:,:,:,1,:);
            vy = currSeg.*currV(:,:,:,2,:);
            vz = currSeg.*currV(:,:,:,3,:);

            % do erosion if mask_erosion_checkbox checked
            if app.VisOptionsApp.mask_erosion_checkbox.Value
                currSeg = mask_erosion(currSeg,0);
            end


            switch app.MapType.Value
                case 'peak velocity'
                    scaletmp = [0 round(app.VENC/10)];
                    cBarString = 'peak velocity (cm/s)';
                    % for cmap, calculate absolute max of the mean
                    tmp = currSeg.*sqrt(vx.^2 + vy.^2 + vz.^2);
                    outVol = squeeze(tmp);

                case 'mean velocity'
                    scaletmp = [0 round(app.VENC/50)];
                    cBarString = 'mean velocity (cm/s)';
                    % for cmap, calculate absolute max of the mean
                    tmp = currSeg.*sqrt(vx.^2 + vy.^2 + vz.^2);
                    outVol = squeeze(tmp);

                case 'kinetic energy'
                    scaletmp = [0 20];
                    cBarString = 'KE (\muJ)';
                    vx = vx/100; % in m/s
                    vy = vy/100;
                    vz = vz/100;

                    % 1 Joule = 1 kg (m/s)^2
                    rho = 1.060;                            % density of blood, in kg/L
                    vox_vol = prod(app.pixdim/1000)*1000;   % volume of voxel, in L
                    vel = (vx.^2 + vy.^2 + vz.^2);          % velocity in m^2/s^2
                    KE = currSeg.*0.5*rho*vox_vol.*vel;
                    outVol = squeeze(1e6*squeeze(KE));    % in uJ

                case 'energy loss'
                    scaletmp = [-0.001 4];
                    cBarString = 'EL (mW)';

                    % calculate viscous energy loss as the divergence of velocity,
                    % from: https://onlinelibrary.wiley.com/doi/10.1002/mrm.26129,
                    % and: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4051863/
                    v1 = squeeze(vx); v2 = squeeze(vy); v3 = squeeze(vz);
                    % calculate gradients
                    [v11, v12, v13] = gradient(v1);
                    [v21, v22, v23] = gradient(v2);
                    [v31, v32, v33] = gradient(v3);

                    % divergence
                    for tt = 1:size(v1,4)
                        div(:,:,:,tt) = squeeze(divergence(v1(:,:,:,tt),v2(:,:,:,tt),v3(:,:,:,tt)));
                    end

                    % the viscous dissipation function at each voxel
                    % Pack all 9 gradient components into a 3x3 cell for clean indexing
                    gradV = {v11, v12, v13; v21, v22, v23; v31, v32, v33};
                    theta_v = 0;
                    for ii = 1:3
                        for jj = 1:3
                            dij = double(ii == jj);
                            theta_v = theta_v + (gradV{ii,jj} + gradV{jj,ii} - (2/3)*div.*dij).^2;
                        end
                    end
                    theta_v = 1/2*theta_v;

                    % dynamic viscosity mu = 0.004 Pa·s
                    EL = currSeg.*0.004 .* theta_v * prod(app.pixdim)/(10*10*10); % voxel size in cm^3
                    outVol = squeeze(EL);

                case 'vorticity'
                    scaletmp = [0 250];
                    cBarString = 'vorticity (rad)';

                    % code adopted from open source left atrial post-processing
                    % software from Oxford (Dr. Aaron Hess):
                    % https://ora.ox.ac.uk/objects/uuid:8f2910d9-44ed-4479-85b1-dbd4f06ea54c
                    vx = squeeze(vx)/100; % in m/s
                    vy = squeeze(vy)/100;
                    vz = squeeze(vz)/100;

                    pixelspacing = app.pixdim./1000;          % in m
                    [X, Y, Z] = meshgrid((1:size(vx,2))*pixelspacing(1),(1:size(vx,1))*pixelspacing(2),(1:size(vx,3))*pixelspacing(3));clear pixelspacing

                    for tt = 1:size(vx,4)
                        [curlx,curly,curlz,cav] = curl(X,Y,Z,vx(:,:,:,tt),vy(:,:,:,tt),vz(:,:,:,tt));
                        cx(:,:,:,tt) = curlx; cy(:,:,:,tt) = curly; cz(:,:,:,tt) = curlz;
                    end
                    vorticity = currSeg.*sqrt(cx.^2+cy.^2+cz.^2);
                    clear cx cy cz curlx curly curlz;
                    outVol = squeeze(vorticity);
            end
            outVol(currSeg==0) = nan;
            if allFrames
                app.mapCache = struct('key',key, 'outVol',outVol, 'currSeg',currSeg);
            end
        end

        % time operation + projection / slice + optional smoothing of the map
        function [outImg, xr, yr] = projectMapImage(app, outVol, currSeg, t)
            switch app.MapTime.Value
                case 'time-resolved'
                    outImg = outVol(:,:,:,t);          % x*y*z*t: select the current frame
                case 'time-averaged'
                    outImg = mean(outVol,4,'omitnan');
                case 'peak'
                    outImg = max(outVol,[],4,'omitnan');
            end
            if contains(app.VisOptionsDropDown.Value,'slice-wise')
                sl = app.SliceSpinner_2.Value;
                outImg = outImg(:,:,sl); smthMask = currSeg(:,:,sl);
            elseif contains(app.VisOptionsApp.projectionDropDown.Value,'mean')
                outImg = mean(outImg,3,'omitnan'); smthMask = max(currSeg,[],3,'omitnan');
            else          % projection 'max'
                outImg = max(outImg,[],3,'omitnan'); smthMask = max(currSeg,[],3,'omitnan');
            end
            if app.VisOptionsApp.smoothMap_checkbox.Value
                smthMask = imresize(smthMask,2,"bilinear");
                smthMask(smthMask < 0.75) = 0;
                outImg = imresize(outImg,2,'bilinear').*smthMask;
            end
            [xg,yg] = meshgrid((1:size(outImg,2))*app.pixdim(1),(1:size(outImg,1))*app.pixdim(2));
            xr = [min(xg(:)) max(xg(:))];
            yr = [min(yg(:)) max(yg(:))];
        end

        % FAST per-frame map update (playback / arrow keys): only the data of the
        % existing image / WSS patch is replaced. Returns false when a full
        % viewMap is needed (nothing drawn yet, cache outdated, ...).
        function done = updateMapFast(app)
            done = false;
            try
                if contains(app.MapType.Value,'None'), done = true; return, end
                t = app.cardiacFrame();
                if strcmp(app.MapType.Value,'wall shear stress')
                    h = findobj(app.MapPlot,'Tag','map_wss');
                    if ~isscalar(h), return, end
                    if numel(app.WSS_matrix) > 1
                        WSS = app.WSS_matrix{t};
                        set(h, 'Faces',app.F_matrix{t}, 'Vertices',app.V_matrix{t}, ...
                            'FaceVertexCData',sqrt(WSS(:,1).^2 + WSS(:,2).^2 + WSS(:,3).^2));
                    end
                    done = true;
                else
                    h = findobj(app.MapPlot,'Tag','map_img');
                    if ~isscalar(h), return, end
                    if ~isempty(app.mapCache) && isequaln(app.mapCache.key, app.mapCacheKey(t))
                        [outImg, xr, yr] = app.projectMapImage(app.mapCache.outVol, app.mapCache.currSeg, t);
                    else
                        % no valid cache (e.g. time-resolved segmentation: the mask
                        % changes every frame): compute ONLY this frame instead of
                        % rotating the velocity volumes of all frames
                        [vol, seg] = app.getMapVolume(t, t);
                        [outImg, xr, yr] = app.projectMapImage(vol, seg, 1);
                    end
                    set(h, 'CData',outImg, 'AlphaData',double(~isnan(outImg)), 'XData',xr, 'YData',yr);
                    done = true;
                end
            catch
                done = false;
            end
        end

        function applyMapZoom(app)
            % Re-apply the shared zoom factor and the pan to both Maps-tab axes (redraws can reset the camera)
            if app.mapZoom == 1 && all(app.mapPan.vis == 0) && all(app.mapPan.map == 0), return, end
            axs  = [app.VisualizationPlot, app.MapPlot];
            pans = {app.mapPan.vis, app.mapPan.map};
            for k = 1:numel(axs)
                app.removeCamPan(axs(k));       % the auto view angle must be computed for the un-panned camera
                axs(k).CameraViewAngleMode = 'auto';
            end
            drawnow;                            % let the auto view angle settle
            for k = 1:numel(axs)
                camzoom(axs(k), app.mapZoom);
                app.applyCamPan(axs(k), pans{k});
            end
        end

        function plotVelocities(app)

            t = app.TimeframeSpinner_3.Value;
            s = app.SliceSpinner.Value;
            currSeg = app.getCurrentSeg(t);

            PCA_masked = app.v(:,:,:,:,t).*repmat(permute(currSeg,[1 2 3 5 4]),[1 1 1 3 1])/10;

            if isempty(app.h1) || ~isvalid(app.h1)
                scaling = round(max(abs(PCA_masked(:))));
                cmap_scaling = dopplermap(1000,1);

                % Apply to all axes once
                colormap(app.Unwrap_1, cmap_scaling);
                colormap(app.Unwrap_2, cmap_scaling);
                colormap(app.Unwrap_3, cmap_scaling);

                % Create images
                app.h1 = imagesc(app.Unwrap_1, PCA_masked(:,:,s,1));
                axis(app.Unwrap_1, 'equal', 'off');
                title(app.Unwrap_1, app.ori.vxlabel);
                app.h2 = imagesc(app.Unwrap_2, PCA_masked(:,:,s,2));
                axis(app.Unwrap_2, 'equal', 'off');
                title(app.Unwrap_2, app.ori.vylabel);
                app.h3 = imagesc(app.Unwrap_3, PCA_masked(:,:,s,3));
                axis(app.Unwrap_3, 'equal', 'off');
                title(app.Unwrap_3, app.ori.vzlabel);

                clim(app.Unwrap_1, [-scaling scaling]);
                clim(app.Unwrap_2, [-scaling scaling]);
                clim(app.Unwrap_3, [-scaling scaling]);

                % Colorbar once
                app.cbar_unwrap = colorbar(app.Unwrap_1, 'Location', 'west');
                xlabel(app.cbar_unwrap, 'velocity (cm/s)', 'FontSize', 12, 'Color', 'black');
                set(app.cbar_unwrap, 'FontSize', 12, 'Color', 'black');
                pos = get(app.cbar_unwrap,'Position');
                set(app.cbar_unwrap, 'Position', [0.01 0.01 pos(3) 0.2]);
            else
                % Update existing images only
                set(app.h1, 'CData', PCA_masked(:,:,s,1));
                set(app.h2, 'CData', PCA_masked(:,:,s,2));
                set(app.h3, 'CData', PCA_masked(:,:,s,3));

                % Update color limits if scaling changed
                scaling = round(max(abs(PCA_masked(:))));
                clim(app.Unwrap_1, [-scaling scaling]);
                clim(app.Unwrap_2, [-scaling scaling]);
                clim(app.Unwrap_3, [-scaling scaling]);
            end


        end
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
            % add path of subfolder function
            loc = mfilename('fullpath');
            cutoff=1;
            srcdir='';
            if ispc
                tag='\';
            else
                tag='/';
            end
            for n=1:numel(loc)-1
                if strcmpi(loc(end-n),tag)
                    cutoff=numel(loc)-n;
                    break;
                end
            end
            srcdir=loc(1:cutoff);

            addpath(genpath(fullfile(srcdir)))

            app.FlowProcessingUIFigure.Icon = 'vectors.png';
            app.MapsPushButton.Icon = 'vectors.png';
            app.VelocityUnwrapping.Icon = 'unwrap.jpg';
            app.DFW.Icon = 'DFW.jpg';
            app.FlowPushButton.Icon = 'waveform.png';

            % Build maskHandles cell array – eliminates all eval(sprintf('app.mask%i...')) calls
            app.maskHandles = {app.mask1, app.mask2, app.mask3, app.mask4, app.mask5, ...
                app.mask6, app.mask7, app.mask8, app.mask9, app.mask10};

            % Initialise visParams cache with sensible defaults
            app.visParams.minVel    = 0;
            app.visParams.maxVel    = 150;
            app.visParams.minQuiver = 0;
            app.visParams.maxQuiver = 100;
            app.visParams.minMap    = 0;
            app.visParams.maxMap    = 150;

            drawnow;
        end

        % Button pushed function: LoadDataButton
        function LoadDataButtonPushed(app, ~)
            clc;

            list = {'Philips .rec','Philips dicom', 'mrStruct .mat','Siemens dicom','GE dicom','United Imaging dicom'};
            [indx,tf] = listdlg('PromptString',{'4D flow file type',...
                'Only one file can be selected',''},...
                'SelectionMode','single','ListString',list);
            filetype = list{indx};

            switch filetype
                case 'Philips .rec'
                    [filename,directory] = uigetfile('*.rec','Select Reconstructed Data');
                    [app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadPARREC(directory, filename);
                case 'Philips dicom'
                    directory = uigetdir('Select parent Philips dicom directory (with 4 subfolders)');
                    [app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadPhilipsDicom(directory);
                case 'mrStruct .mat'
                    [filename,directory] = uigetfile('*.mat','Select Reconstructed Data');
                    % quick check that both files exist
                    if ~exist(fullfile(directory,'mag_struct.mat'),'file') || ~exist(fullfile(directory,'vel_struct.mat'),'file')
                        error('both mag_struct.mat and vel_struct.mat needed for loading in mrStruct files');
                    end
                    [app.directory, app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadMrStruct(directory);
                case 'Siemens dicom'
                    directory = uigetdir('Select parent Siemens dicom directory (with 4 subfolders)');
                    % quick check that all directories exist
                    if length(dir(directory)) ~= 6 % includes . and ..
                        error('directory does not contain 4 subfolders (with Siemens dicoms)');
                    end
                    [app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadSiemensDicom(directory);
                case 'GE dicom'
                    directory = uigetdir('Select parent GE dicom directory (with 4 subfolders)');
                    % quick check that all directories exist
                    if length(dir(directory)) ~= 6 % inclues . and ..
                        error('directory does not contain 4 subfolders (with GE dicoms)');
                    end
                    [app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadGEDicom(directory);

                case 'United Imaging dicom'
                    directory = uigetdir('Select parent United Imaging dicom directory (with 4 subfolders)');
                    % quick check that all directories exist
                    if length(dir(directory)) ~= 6 % inclues . and ..
                        error('directory does not contain 4 subfolders (with United Imaging dicoms)');
                    end
                    [app.nframes, app.res, app.fov, app.pixdim, app.timeres, app.v, app.MAG, ...
                        app.magWeightVel, app.angio, app.vMean, app.VENC, app.ori] = loadUnitedImagingDicom(directory);
            end
            app.directory = directory;

            % re-focus the figure
            figure(app.FlowProcessingUIFigure);

            % initialize the mask
            app.mask = ones(size(app.angio));

            % add to info table
            app.ScanInfoTable.Data = cat(2,cellstr([num2str(app.res(1)) ' x ' num2str(app.res(2)) ' x ' num2str(app.res(3))]),...
                cellstr([num2str(round(app.pixdim(1),1)) ' x ' num2str(round(app.pixdim(2),1)) ' x ' num2str(round(app.pixdim(3),1))]),...
                cellstr(num2str(app.timeres)),cellstr(num2str(app.nframes)), cellstr(num2str(app.VENC/10)));

            app.DataDirectoryEditField.Value = app.directory;
            % crop info
            app.CropInfoTable.Data = cat(1,cellstr([num2str(1) ' to ' num2str(app.res(1))]),...
                cellstr([num2str(1) ' to ' num2str(app.res(2))]),...
                cellstr([num2str(1) ' to ' num2str(app.res(3))]));

            updateMIPs(app);

            clc;
            disp('View 3D Vasculature')

            normed_MIP = app.angio./max(app.angio(:));
            % fit a Gaussian to non-zero elements to determine threshold
            [muhat,sigmahat] = norm_fit(normed_MIP(:));

            app.segment = zeros(size(app.angio));
            app.segment(normed_MIP>muhat+2*sigmahat) = 1;

            app.segment = bwareaopen(app.segment,round(sum(app.segment(:)).*0.005),6); %The value at the end of the commnad in the minimum area of each segment to keep
            app.segment = imfill(app.segment,18,'holes'); % Fill in holes created by slow flow on the inside of vessels
            app.segment = single(app.segment);

            % find and initialize the peak velocity frame
            Vmag = repmat(app.segment,[1 1 1 app.nframes]).*squeeze(sqrt(sum(app.v.^2,4)));
            idx = find(app.segment);
            for t = 1:app.nframes
                tmp = Vmag(:,:,:,t);
                mean_velo(t) = mean(tmp(idx));
            end
            [~,app.time_peak] = find(mean_velo==max(mean_velo));

            % initialize the mask
            app.mask = ones(size(app.angio));

            View3DSegmentation(app);

            % set intial parameters
            app.rotAngles = [0 0];
            app.rotAngles2 = [0 0 0];
            app.isRawDataCropped = 0;

            % auto-crop is offered once a segmentation is loaded or updated
            app.AutoCropButton.Visible = 'off';

            app.ViewDataButton.Enable = 'on';
            app.FramesToUse.Enable = 'on';
            app.FramesToUse.Value = ['1:' num2str(app.nframes)];

            app.ManualsegmentationupdateButton.Visible = 'on';
        end

        % Button pushed function: ViewDataButtonPushed
        function ViewDataButtonPushed(app, ~)
            % collect data to view in View4D
            View4D(cat(1,cat(2,(app.MAG*app.VENC*2)-app.VENC,squeeze(app.v(:,:,:,1,:))),...
                cat(2,squeeze(app.v(:,:,:,2,:)),squeeze(app.v(:,:,:,3,:)))),[],'axisnames',{'','',''});
        end

        % Button pushed function: SaveAppStateButton
        function SaveAppStateButtonPushed(app, ~)
            % get output name
            [file,path] = uiputfile([app.directory '\*.mat'],'Select app state file name and location');
            if isequal(file,0), return, end
            filename = fullfile(path,file);

            state = struct();
            props = properties(app);
            for i = 1:length(props)
                name = props{i};
                comp = app.(name);  % May be a component or a property, so far...
                c = string(class(comp));
                if c == "matlab.ui.control.NumericEditField" ...
                        || c == "matlab.ui.control.EditField" ...
                        || c == "matlab.ui.control.CheckBox"
                    state.(name)= comp.Value;
                elseif c == "matlab.ui.control.DropDown"
                    % These are weird, had to be specially handled to save a string
                    % instead of an index into the list:
                    v = comp.Value;
                    if  ~isempty(v)
                        id = find(strcmp(comp.Items,v));
                        state.(name)= comp.Items{id};
                    end
                elseif c == "matlab.ui.container.CheckBoxTree"
                    for ii = 1:size(comp.CheckedNodes,1)
                        tag(ii) = string(app.(name).CheckedNodes(ii).Tag);
                    end
                    if exist('tag','var')
                        state.(name) = tag;
                    end
                elseif c == "matlab.ui.control.ListBox"
                    state.(name) = comp.Items;
                elseif c == "matlab.ui.control.Table"
                    state.(name) = comp.Data;
                end
            end
            % we also load the privateValuesList and loop through that
            allValues = struct(); visOptions = struct();
            privateValuesList;  % loads appPrivateValues
            for i = 1:length(appPrivateValues)
                name = appPrivateValues(i);
                if contains(name,'VisOptionsApp')
                    % we loop through and save the VisOptionsApp state
                    tempApp = app.VisOptionsApp;
                    propsVisOptions = properties(tempApp);
                    for ii = 1:length(propsVisOptions)
                        nameVisOptions = propsVisOptions{ii};
                        comp = tempApp.(nameVisOptions);  % May be a component or a property, so far...
                        c = string(class(comp));
                        if c == "matlab.ui.control.NumericEditField" ...
                                || c == "matlab.ui.control.EditField" ...
                                || c == "matlab.ui.control.CheckBox"
                            visOptions.(nameVisOptions)= comp.Value;
                        elseif c == "matlab.ui.control.DropDown"
                            % These are weird, had to be specially handled to save a string
                            % instead of an index into the list:
                            v = comp.Value;
                            if  ~isempty(v)
                                id = find(strcmp(comp.Items,v));
                                visOptions.(nameVisOptions)= comp.Items{id};
                            end
                        elseif c == "matlab.ui.container.CheckBoxTree"
                            for ii = 1:size(comp.CheckedNodes,1)
                                tag(ii) = string(tempApp.(nameVisOptions).CheckedNodes(ii).Tag);
                            end
                            if exist('tag','var')
                                visOptions.(nameVisOptions) = tag;
                            end
                        elseif c == "matlab.ui.control.ListBox"
                            visOptions.(nameVisOptions) = comp.Items;
                        elseif c == "matlab.ui.control.Table"
                            visOptions.(nameVisOptions) = comp.Data;
                        end
                    end
                else
                    allValues.(name) = app.(name);
                end
            end
            % A normal save silently skips (with only a warning) any variable
            % larger than 2 GB, which leaves a file WITHOUT the data. Check the
            % file afterwards and, if needed, save again in the 7.3 format.
            lastwarn('');
            save(filename,'state','allValues','visOptions');
            saved = {whos('-file',filename).name};
            if ~all(ismember({'state','allValues','visOptions'}, saved))
                fprintf('Save app state: %s\nSaving again with -v7.3 (large data)...\n', lastwarn);
                hW = waitbar(0.5,'Large data set: saving in v7.3 format, this can take a while...');
                save(filename,'state','allValues','visOptions','-v7.3');
                if ishandle(hW), close(hW); end
                saved = {whos('-file',filename).name};
            end
            if ~all(ismember({'state','allValues','visOptions'}, saved))
                uialert(app.FlowProcessingUIFigure, ...
                    ['The app state file was NOT written completely (missing: ' ...
                     strjoin(setdiff({'state','allValues','visOptions'}, saved),', ') '). ' ...
                     'Check the MATLAB command window for the reason (' lastwarn ').'], ...
                    'Saving failed','Icon','error');
                return
            end
            % inform of the saving
            msgbox(['App state saved to ' filename], 'Saving complete','replace')
        end

        % Button pushed function: RestoreAppStateButton
        function RestoreAppStateButtonPushed(app, ~)
            if ~isempty(app.directory)
                [file,path] = uigetfile([app.directory '\*.mat'],'Selection app state file name');
            else
                [file,path] = uigetfile('*.mat','Selection app state file name');
            end
            if isequal(file,0), return, end
            filename = fullfile(path,file);

            saved = {whos('-file',filename).name};
            missing = setdiff({'state','allValues','visOptions'}, saved);
            if ~isempty(missing)
                uialert(app.FlowProcessingUIFigure, ...
                    ['This file is not a complete app state (missing: ' strjoin(missing,', ') ...
                     '). The data was not stored when it was saved (typically because it was larger than 2 GB ' ...
                     'and saved in the old MAT format). Load the data again and save a new app state.'], ...
                    'Cannot restore','Icon','error');
                return
            end
            load(filename, 'state','allValues','visOptions')
            fields = fieldnames(state);
            for i = 1:length(fields)
                name = fields{i};
                try   % or could use isprop(app, name) to test presence
                    comp = app.(name);
                    if class(comp) == "matlab.ui.container.CheckBoxTree"
                        tags = state.(name);
                        for ii = 1:size(tags,2)
                            checkedNodes(ii) = findall(0,'tag',tags(ii));
                        end
                        app.(name).CheckedNodes = checkedNodes;
                    elseif class(comp) == "matlab.ui.control.ListBox"
                        comp.Items = state.(name);
                    elseif class(comp) == "matlab.ui.control.Table"
                        comp.Data = state.(name);
                    else
                        comp.Value = state.(name);
                    end
                catch err
                    disp(['Did not use saved field', name, ': ', err.identifier])
                end
            end
            % we also load the privateValuesList and loop through that
            privateValuesList;  % loads appPrivateValues
            for i = 1:length(appPrivateValues)
                name = appPrivateValues(i);
                if contains(name,'VisOptionsApp')
                    app.VisOptionsApp = VisOptionsDialog(app, round(app.VENC/10));
                    % we loop through and save the VisOptionsApp state
                    fields = fieldnames(visOptions);
                    for ii = 1:length(fields)
                        visOptionsName = fields{ii};
                        try   % or could use isprop(app, name) to test presence
                            comp = app.VisOptionsApp.(visOptionsName);
                            if class(comp) == "matlab.ui.container.CheckBoxTree"
                                tags = visOptions.(visOptionsName);
                                for ii = 1:size(tags,2)
                                    checkedNodes(ii) = findall(0,'tag',tags(ii));
                                end
                                app.VisOptionsApp(visOptionsName).CheckedNodes = checkedNodes;
                            elseif class(comp) == "matlab.ui.control.ListBox"
                                comp.Items = visOptions.(visOptionsName);
                            elseif class(comp) == "matlab.ui.control.Table"
                                comp.Data = visOptions.(visOptionsName);
                            else
                                comp.Value = visOptions.(visOptionsName);
                            end
                        catch err
                            disp(['Did not use saved field', name, ': ', err.identifier])
                        end
                    end
                else
                    try
                        app.(name) = allValues.(name);
                    catch
                        warning('%s is not a member of app group',name);
                    end
                end
            end

            app.savedVessels = normalizeVessels(app, app.savedVessels);
            updateVesselDropDown(app);   % saved vessels (drop-down next to 'Parameter')

            % try to run some basic functions
            isCrop = ~isempty(app.isRawDataCropped) && all(app.isRawDataCropped(:));
            isSeg  = ~isempty(app.isSegmentationLoaded) && all(app.isSegmentationLoaded(:));
            app.AutoCropButton.Visible = matlab.lang.OnOffSwitchState(~isCrop && isSeg);
            app.ViewDataButton.Enable = 'on';
            app.ManualsegmentationupdateButton.Visible = 'on';
            try
                View3DSegmentation(app);
            catch err
                disp(['could not restore View3DSegmentation: ', err.identifier])
            end
            try
                updateMIPs(app);
            catch err
                disp(['could not restore  updateMIPs: ', err.identifier])
            end
            try
                app.TimeframeSpinner_3.Limits = [1,app.nframes];
                app.SliceSpinner.Limits = [1 size(app.angio,3)];
                app.PeaksystoleEditField.Value = num2str(app.time_peak);
                app.TimeframeSpinner_3.Value = app.time_peak;

                % if we have been on this page before and already have a slice,
                app.SliceSpinner.Value = round(size(app.angio,3)/2);
                app.h1 = [];
                plotVelocities(app);
            catch err
                disp(['could not restore  plotVelocities: ', err.identifier])
            end
            app.mapCache = [];
            try
                app.TimeframeSpinnerLabel.Enable = 'on';
                app.TimeframeSpinner.Enable = 'on';
                if app.TimeframeSpinner.Value > app.nframes, app.TimeframeSpinner.Value = 1; end   % limit may have been extended by multi-cycle pathlines
                app.TimeframeSpinner.Limits = [1,app.nframes];
                app.CalculateMap.Enable = 'on';
                app.TimeframeSpinner.Value = app.time_peak;

                app.SaveAnimation.Enable = 'on';
                app.SaveRotatedAnimation.Enable = 'on';
                app.PlayButton.Enable = 'on';
                app.PlayFPSSpinner.Enable = 'on';
                app.VisOptions.Enable = 'on';
                app.MapROIanalysis.Enable = 'on';
                app.MapVolumetricanalysis.Enable = 'on';
                value = app.VisOptionsDropDown.Value;
                switch value
                    case 'slice-wise'
                        % add the magnitude slice, and re-plot the velocity vectors
                        % only in that slice
                        app.SliceSpinner_2Label.Visible = 'on';
                        app.SliceSpinner_2Label.Enable = 'on';
                        app.SliceSpinner_2.Visible = 'on';
                        app.SliceSpinner_2.Enable = 'on';
                        app.SliceSpinner_2.Value = round(size(app.angio,3)/2);
                        app.SliceSpinner_2.Limits = [1 size(app.angio,3)];

                        app.MapVolumetricanalysis.Enable = 'off';

                        app.VisOptionsApp.projectionDropDown.Enable = 'off';
                        app.VisOptionsApp.projectionDropDown_Label.Enable = 'off';
                        app.VisTypeDropDown.Value = 'Vectors';
                    case 'segmentation'
                        app.SliceSpinner_2Label.Visible = 'off';
                        app.SliceSpinner_2Label.Enable = 'off';
                        app.SliceSpinner_2.Visible = 'off';
                        app.SliceSpinner_2.Enable = 'off';

                        app.MapVolumetricanalysis.Enable = 'on';

                        app.VisOptionsApp.projectionDropDown.Enable = 'on';
                        app.VisOptionsApp.projectionDropDown_Label.Enable = 'on';
                        app.VisTypeDropDown.Items = {'Vectors','Streamlines'};
                    case 'centerline contours'
                        app.SliceSpinner_2Label.Visible = 'off';
                        app.SliceSpinner_2Label.Enable = 'off';
                        app.SliceSpinner_2.Visible = 'off';
                        app.SliceSpinner_2.Enable = 'off';

                        app.MapVolumetricanalysis.Enable = 'on';

                        app.VisOptionsApp.projectionDropDown.Enable = 'on';
                        app.VisOptionsApp.projectionDropDown_Label.Enable = 'on';

                        app.VisTypeDropDown.Items = {'Vectors','Streamlines','Pathlines'};
                end
                app.TimeframeSpinner.Value = app.time_peak;
                app.VisOptionsApp = VisOptionsDialog(app, round(app.VENC/10));
                updateVisualization(app);
                viewMap(app);
            catch err
                disp(['could not restore  updateVisualization: ', err.identifier])
            end
            try
                % flow tab: no highlighted point / stored camera of the previous session
                app.flowPickIdx = [];
                app.flowViewUserSet = false;
                app.UpdatePlaneButton.Visible = 'off';
                app.ViewCurrentVectorsCheckBox.Visible = 'off';
                delete(findall(app.View3D_2,'Tag','flowPickVectors'));
                if ~isempty(app.flowPulsatile_vol)
                    app.DisplayDistanceCheckbox.Enable = true;
                    app.DisplayDistanceCheckbox.Visible = 'on';
                    app.ParameterDropDown.Enable = true;
                    app.ParameterDropDown.Visible = 'on';
                    app.ParameterLabel.Visible = 'on';
                end
                plotWaveforms(app);
            catch err
                disp(['could not restore  plotWaveforms: ', err.identifier])
            end
        end

        % Button pushed function: ClearAppAndRestartButton
        function ClearAppAndRestartButtonPushed(app, ~)
            try
                if ~isempty(app.VisOptionsApp) && ...
                        ishandle(app.VisOptionsApp.VisOptionsDialogUIFigure)
                    delete(app.VisOptionsApp.VisOptionsDialogUIFigure);
                end
            catch
            end
            delete(app.FlowProcessingUIFigure);  % close the app
            close all force;
            FlowProcessing;                      % re-open it
        end

        % Button pushed function: LoadSegmentationButton
        function LoadSegmentationButtonPushed(app, ~)

            app.aorta_seg = [];
            app.segNiftiInfo = [];  app.segNiftiPerm = [1 2 3];
            currDir = pwd;
            cd(app.directory);
            % if clicked, let the user pick the directory containg the pre-segmented
            % dicoms, load them in and save them, also update 3D view
            [tmp,app.segDirectory] = uigetfile(fullfile(app.directory,'*.dcm;*nii.gz;*.nii'),'Select Segmentation (*.dcm or *.nii)');
            app.SegmentationDirectoryEditField.Value = app.segDirectory;

            if strncmp(tmp(end-2:end),'dcm',3)
                files = dir([app.segDirectory '/*.dcm']);
                % reset the aorta segmentation
                app.aorta_seg = zeros(size(app.angio));
                for ii = 1:numel(files)
                    img(:,:,ii) = dicomread([app.segDirectory '/' files(ii).name]);
                end
                img(find(img)) = 1;
                app.aorta_seg = double(img);
            elseif strncmp(tmp(end-5:end),'nii.gz',5) % .nii.gz file output from nnUNET
                % find the other files (if they exist) with the same ending
                tmp2 = dir([app.segDirectory, '*nii.gz']);
                % the voxel axes of the nifti may be ordered differently from the
                % 4D flow array: decide from the nifti header (see niftiPermutation)
                info_tmp = niftiinfo(fullfile(tmp2(1).folder,tmp));
                perm = app.niftiPermutation(info_tmp);
                app.segNiftiInfo = info_tmp;  app.segNiftiPerm = perm;
                if length(tmp2)==app.nframes    % we have a time-resolved segmentation!
                    fprintf('Time-resolved segmentation, loading %i segmentations...\n',length(tmp2))
                    for ii = 1:length(tmp2)
                        vol = permute(double(niftiread(fullfile(tmp2(ii).folder,tmp2(ii).name))), perm);
                        if ii == 1
                            app.aorta_seg = zeros([size(vol) app.nframes]);
                        end
                        app.aorta_seg(:,:,:,ii) = vol;
                    end
                    app.isTimeResolvedSeg = 1;
                    app.SegTimeframeSpinner.Enable = 'on';
                    app.SegTimeframeSpinner.Limits = [0 app.nframes];
                else    % only one frame
                    app.aorta_seg = permute(double(niftiread(fullfile(app.segDirectory,tmp))), perm);
                end
            elseif strncmp(tmp(end-3:end),'.nii',3)
                app.aorta_seg = double(niftiread(fullfile(app.segDirectory,tmp)));
                info_tmp = niftiinfo(fullfile(app.segDirectory,tmp));
                perm = app.niftiPermutation(info_tmp);
                app.segNiftiInfo = info_tmp;  app.segNiftiPerm = perm;
                app.aorta_seg = permute(app.aorta_seg, perm);
            else    % the files are still dicoms but not with a dicom ending?
                files = dir([app.segDirectory '/*IM*']);
                % reset the aorta segmentation
                app.aorta_seg = zeros(size(app.angio));
                for ii = 1:numel(files)
                    img(:,:,ii) = dicomread([app.segDirectory '/' files(ii).name]);
                end
                img(find(img)) = 1;
                app.aorta_seg = double(img);
            end

            if app.isRawDataCropped     % crop the corresponding segmentation volume
                [x, y, z] = ind2sub(size(app.mask),find(app.mask));
                lx = length(unique(x)); ly = length(unique(y)); lz = length(unique(z));
                maskIdx = find(app.mask);
                if prod(size(app.aorta_seg,1:3)) ~= length(maskIdx)
                    if app.isTimeResolvedSeg
                        tempIMG = reshape(app.aorta_seg,[prod(app.res),app.nframes]);
                    else
                        tempIMG = reshape(app.aorta_seg,[prod(app.res),1]);
                    end
                    tempIMG = tempIMG(maskIdx,:);
                    if app.isTimeResolvedSeg
                        tempIMG = reshape(tempIMG,lx,ly,lz,app.nframes);
                    else
                        tempIMG = reshape(tempIMG,lx,ly,lz);
                    end
                    app.aorta_seg = tempIMG;
                    clear tempIMG;
                end
            end

            app.isSegmentationLoaded = 1;
            app.ManualsegmentationupdateButton.Visible = 'on';
            if ~app.isRawDataCropped
                app.AutoCropButton.Visible = 'on';      % crop the data around the loaded segmentation
            end

            if app.isTimeResolvedSeg
                app.SegTimeframeSpinner.Value = app.time_peak;
            end

            % enable flip checkbox now
            app.flipSegLabel.Visible = 'on';
            app.flipsegio.Visible = 'on';
            app.flipseglr.Visible = 'on';
            app.flipsegud.Visible = 'on';

            % we assume mask is 0 or 1, if values higher than one, assign
            % them to a separate mask
            if max(app.aorta_seg(:)) > 1 && size(app.aorta_seg,4) == 1  % no time-resolved multi-masks
                tmpMask = zeros([size(app.aorta_seg), max(app.aorta_seg(:))]);
                % create a 5th dimension of mask (4th is time, usually 1)
                for ii = 1:max(app.aorta_seg(:))
                    tmp = zeros(size(app.aorta_seg));
                    tmp(app.aorta_seg == ii) = 1;
                    tmpMask(:,:,:,ii) = tmp;
                    app.maskHandles{ii}.Visible = 'on';
                    app.maskHandles{ii}.Value   = 1;
                end
                app.aorta_seg = tmpMask; clear tmp tmpMask;
                app.MaskLabel.Visible = 'on';
            else
                % keep hidden, but turn on mask1 for viewing
                app.mask1.Value = 1;
            end

            View3DSegmentation(app);
            cd(currDir);

            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: FramesToUseValueChanged
        function FramesToUseValueChanged(app, ~)

            str = app.FramesToUse.Value;
            ptRange = str2num(str);

            % first we recalculate the angio, then show the result
            [app.magWeightVel, app.angio] = calc_angio(app.MAG(:,:,:,ptRange), app.v(:,:,:,:,ptRange), app.VENC);
            updateMIPs(app);
            normed_MIP = app.angio./max(app.angio(:));
            % fit a Gaussian to non-zero elements to determine threshold
            [muhat,sigmahat] = norm_fit(normed_MIP(:));

            app.segment = zeros(size(app.angio));
            app.segment(normed_MIP>muhat+2*sigmahat) = 1;

            app.segment = bwareaopen(app.segment,round(sum(app.segment(:)).*0.005),6); %The value at the end of the commnad in the minimum area of each segment to keep
            app.segment = imfill(app.segment,18,'holes'); % Fill in holes created by slow flow on the inside of vessels
            app.segment = single(app.segment);

            View3DSegmentation(app);
        end

        % Value changed function: flipseglr
        function flipseglrValueChanged(app, ~)
            app.aorta_seg = flip(app.aorta_seg,2);
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: flipsegud
        function flipsegudValueChanged(app, ~)
            app.aorta_seg = flip(app.aorta_seg,1);
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: flipsegio
        function flipsegioValueChanged(app, ~)
            app.aorta_seg = flip(app.aorta_seg,3);
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask1
        function mask1ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask2
        function mask2ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            updateMIPs(app);
        end

        % Value changed function: mask3
        function mask3ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask4
        function mask4ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            updateMIPs(app);
        end

        % Value changed function: mask5
        function mask5ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask6
        function mask6ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask7
        function mask7ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            updateMIPs(app);
        end

        % Value changed function: mask8
        function mask8ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask9
        function mask9ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: mask10
        function mask10ValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            app.is3DSegChanged = 1;
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateMIPs(app);
        end

        % Value changed function: SegTimeframeSpinner
        function SegTimeframeSpinnerValueChanged(app, ~)
            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            if ~app.isRawDataCropped
                updateMIPs(app);
            end
        end

        % Button pushed function: MapsPushButton
        function MapsPushButtonPushed(app, ~)
            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FinishedCroppingButton.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            else % to ensure that updated thresholding is applied to aorta_seg
                if (~app.isSegmentationLoaded)
                    app.aorta_seg = app.segment;
                end
            end

            app.mapCache = [];       % velocity data may have been corrected on other tabs
            % switch to the correct tab and enable fields
            app.TabGroup.SelectedTab = app.Maps;
            app.TimeframeSpinnerLabel.Enable = 'on';
            app.TimeframeSpinner.Enable = 'on';
            if app.TimeframeSpinner.Value > app.nframes, app.TimeframeSpinner.Value = 1; end   % limit may have been extended by multi-cycle pathlines
            app.TimeframeSpinner.Limits = [1,app.nframes];

            app.CalculateMap.Enable = 'on';

            if app.isTimeResolvedSeg
                Vmag = app.aorta_seg.*squeeze(sqrt(sum(app.v.^2,4)));
                idx = find(mean(app.aorta_seg,4));
            else
                currSeg = app.getCurrentSeg(app.TimeframeSpinner.Value);
                Vmag = repmat(currSeg,[1 1 1 app.nframes]).*squeeze(sqrt(sum(app.v.^2,4)));
                idx = find(sum(currSeg,4));
            end
            for t = 1:app.nframes
                tmp = Vmag(:,:,:,t);
                mean_velo(t) = mean(tmp(idx));
            end
            [~,app.time_peak] = find(mean_velo==max(mean_velo));

            app.PeaksystoleEditField.Value = num2str(app.time_peak);
            app.TimeframeSpinner.Value = app.time_peak;

            % view vectors
            app.VisOptionsApp = VisOptionsDialog(app, round(app.VENC/10));
            if contains(app.VisOptionsDropDown.Value,'slice-wise')
                app.VisOptionsApp.surfaceDropDown.Items = {'none','segmentation surface'};
                app.VisOptionsApp.surfaceDropDown.Value = 'none';
            else
                app.VisOptionsApp.surfaceDropDown.Value = '3D surface';
            end
            colormap(app.VisualizationPlot, 'jet');
            clim(app.VisualizationPlot, [0 app.VENC/10]);

            % Colorbar once
            colorbar(app.VisualizationPlot,'off');
            app.cbar_vis = colorbar(app.VisualizationPlot);

            % reset the patches
            app.streamPatch = [];
            app.vectorPatch = [];
            idxToRemove = [];
            for ii = 1:numel(app.VisualizationPlot.Children)
                if contains(app.VisualizationPlot.Children(ii).Tag,'vector_patch')
                    idxToRemove = cat(1,idxToRemove,ii);
                end
            end
            delete(app.VisualizationPlot.Children(idxToRemove));

            idxToRemove = [];
            for ii = 1:numel(app.VisualizationPlot.Children)
                if contains(app.VisualizationPlot.Children(ii).Tag,'streamline_patch')
                    idxToRemove = cat(1,idxToRemove,ii);
                end
            end
            delete(app.VisualizationPlot.Children(idxToRemove));

            app.vis3Dsurface = [];
            app.vis3DSegsurface = [];
            idxToRemove = [];
            for ii = 1:numel(app.VisualizationPlot.Children)
                if contains(app.VisualizationPlot.Children(ii).Tag,'3D_seg_surface')
                    idxToRemove = cat(1,idxToRemove,ii);
                end
                if contains(app.VisualizationPlot.Children(ii).Tag,'3D_surface')
                    idxToRemove = cat(1,idxToRemove,ii);
                end
            end
            delete(app.VisualizationPlot.Children(idxToRemove));

            updateVisualization(app);
            app.SaveAnimation.Enable = 'on';
            app.SaveRotatedAnimation.Enable = 'on';
            app.PlayButton.Enable = 'on';
            app.PlayFPSSpinner.Enable = 'on';
            app.VisOptions.Enable = 'on';
            app.MapROIanalysis.Enable = 'on';
            app.MapVolumetricanalysis.Enable = 'on';
        end

        % Button pushed function: FlowPushButton
        function FlowPushButtonButtonPushed(app, ~)

            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FinishedCroppingButton.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            end

            % these are hard-coded for now
            sortingCriteria = 3;
            spurLength = 3;

            se = strel('sphere',1);
            if app.isSegmentationLoaded
                if app.isTimeResolvedSeg
                    ss = imerode(app.aorta_seg(:,:,:,app.time_peak),se);
                else
                    currSeg = app.getCurrentSeg();
                    ss = imerode(currSeg,se);
                end
            else
                ss = imerode(app.segment,se);
            end
            [~,~, app.branchList, ~] = feature_extraction( ...
                sortingCriteria, spurLength, app.vMean, ss);

            reset3DSegmentationAndCenterline(app);
            app.TabGroup.SelectedTab = app.FlowandPulseWaveVelocityTab;
        end

        % Button pushed function: Reset3DviewButton
        function Reset3DviewButtonPushed(app, ~)
            reset3DSegmentationAndCenterline(app);
        end

        % Button pushed function: UpdatePlaneButton
        function UpdatePlaneButtonPushed(app, ~)
            % Inspect / adjust the cross-sectional plane at the clicked centerline point.
            % The plane is rotated in the 3D view (utilities/contour/PlaneGizmo.m); the images,
            % contour and flow are shown in a dialog (utilities/contour/editPlaneContour.m).
            idx = app.flowPickIdx;
            if isempty(idx) || isempty(app.contours) || isempty(app.vesselTangent) || isempty(app.tangent_V)
                return
            end
            p   = round(double(app.branchActual(idx,:)));
            lin = sub2ind(size(app.angio), p(1), p(2), p(3));

            data = struct();
            data.angio = app.angio;
            data.MAG   = app.MAG;
            data.v     = app.v;
            % segmentation as used by the flow calculation (runFlowCalculation)
            if app.isTimeResolvedSeg
                data.seg = app.aorta_seg;
            elseif app.isSegmentationLoaded
                data.seg = double(app.getCurrentSeg(1));
            else
                data.seg = [];
            end
            data.isSegLoaded       = app.isSegmentationLoaded;
            data.isTimeResolvedSeg = app.isTimeResolvedSeg;
            data.nframes    = app.nframes;
            data.timeres    = app.timeres;
            data.pixdim     = app.pixdim;
            data.planeWidth = app.contourCoords.planeWidth;
            data.center     = double(app.branchActual(idx,:));
            data.T          = double(app.vesselTangent(idx,:));
            data.V2         = double(app.tangent_V(idx,:));
            % the dialog opens at the peak systolic frame
            if ~isempty(app.time_peak) && isfinite(app.time_peak(1))
                data.peakFrame = app.time_peak(1);
            else
                [~, data.peakFrame] = max(app.flowPulsatile_vol(lin,:));
            end
            % contour that was stored when this plane was applied before (hand-edited frames only)
            data.storedMask   = [];
            data.editedFrames = [];
            nPxC = size(app.contours, 2);
            Wc   = round(sqrt(nPxC));
            if Wc*Wc == nPxC && numel(app.planeEdits) >= idx && ~isempty(app.planeEdits{idx})
                data.storedMask   = reshape(double(app.contours(idx,:,:)), Wc, Wc, []);
                data.editedFrames = app.planeEdits{idx};
            end
            data.onSaveVessel = @(name, Rv, info) app.registerVessel(idx, name, Rv, info);   % saved vessel -> drop-down next to 'Parameter'
            data.origFlow   = app.flowPulsatile_vol(lin,:);
            data.origArea   = app.area_val(idx,:);
            data.previewFcn = @(R) app.previewFlowPlane(idx, R);
            data.onApply    = @(res) app.finishPlaneEdit(idx, res);
            data.onCancel   = @() app.finishPlaneEdit(idx, []);

            app.UpdatePlaneButton.Enable = 'off';
            T  = data.T / norm(data.T);
            V2 = data.V2 - dot(data.V2, T) * T;  V2 = V2 / norm(V2);
            app.planeEditor = editPlaneContour(data, idx);
            try
                app.planeGizmo  = PlaneGizmo(app.View3D_2, data.center, T, V2, cross(T, V2), ...
                    data.planeWidth, @(T, V2, V3) app.planeEditor.setBasis(T, V2, V3));
            catch ME
                try app.planeEditor.close(); catch, end        % no dialog without a gizmo
                planeEditorActive(app);
                rethrow(ME);
            end
        end

        % Value changed function: ViewCurrentVectorsCheckBox
        function ViewCurrentVectorsCheckBoxValueChanged(app, ~)
            % show / hide the velocity vectors of the inspected contour (of the plane being edited, if any)
            app.drawCurrentVectors(app.flowPickIdx, app.flowPreviewR);
        end

        function tf = planeEditorActive(app)
            % true while the plane / contour dialog is really open. When it is gone without telling us
            % (closed some other way, or an error while it was opening), the leftover state is cleaned up.
            tf = false;
            if ~isempty(app.planeEditor)
                try
                    tf = logical(app.planeEditor.isOpen());
                catch
                    tf = false;
                end
            end
            if ~tf && (~isempty(app.planeEditor) || ~isempty(app.planeGizmo))
                if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo), delete(app.planeGizmo); end
                app.planeGizmo   = [];
                app.planeEditor  = [];
                app.flowPreviewR = [];
                app.UpdatePlaneButton.Enable = 'on';
            end
        end

        function finishPlaneEdit(app, idx, res)
            % the plane dialog was closed: res = [] (cancelled) or the edited plane
            if ~isempty(app.planeGizmo) && isvalid(app.planeGizmo), delete(app.planeGizmo); end
            app.planeGizmo  = [];
            app.planeEditor = [];
            app.flowPreviewR = [];
            app.UpdatePlaneButton.Enable = 'on';
            if isempty(res)
                app.previewFlowPlane(idx, []);      % back to the stored contour
            else
                applyFlowPlaneEdit(app, idx, res);
            end
        end

        function previewFlowPlane(app, idx, R)
            % show the contour of the plane being edited in the Flow tab 3D view
            % (R = [] restores the stored contour)
            ax3 = app.View3D_2;
            app.flowPreviewR = R;
            delete(findall(ax3,'Tag','flowPickContour'));
            if ~isempty(R) && ~isempty(app.planeGizmo) && isvalid(app.planeGizmo)
                app.planeGizmo.setBasis(R.T, R.V2, R.V3);
            end
            app.drawCurrentVectors(idx, R);         % 'view current vectors' (if checked)
            if isempty(R)
                [cx, cy, cz] = app.flowContourLine(idx);
            else
                [cx, cy, cz] = maskOutline3D(R.mask(:,:,1), R.Xr, R.Yc, R.Zs);
            end
            if isempty(cx), return, end
            held = ishold(ax3); hold(ax3,'on');
            plot3(ax3, cx, cy, cz, '-', 'Color',[0 0 0 0.3], 'LineWidth',3, ...
                'Tag','flowPickContour', 'HitTest','off', 'PickableParts','none');
            if ~held, hold(ax3,'off'); end
            drawnow limitrate;
        end

        function applyFlowPlaneEdit(app, idx, R)
            % write the edited plane (orientation, contour, area, flow) of centerline
            % point idx back into the stored flow results
            p   = round(double(app.branchActual(idx,:)));
            lin = sub2ind(size(app.angio), p(1), p(2), p(3));
            nPx = numel(R.Xr);

            app.vesselTangent(idx,:)    = R.T;
            app.tangent_V(idx,:)        = R.V2;
            app.contourCoords.x(idx,:)  = R.Xr(:)';     % row positions (dim 1)
            app.contourCoords.y(idx,:)  = R.Yc(:)';     % column positions (dim 2)
            app.contourCoords.z(idx,:)  = R.Zs(:)';     % slice positions (dim 3)
            app.contours(idx,:,:)       = reshape(R.mask, [1 nPx size(R.mask,3)]);
            app.contourCoords.seg(idx,:) = reshape(R.mask(:,:,1), [1 nPx]);
            app.area_val(idx,:)         = R.area;
            app.flowPulsatile_vol(lin,:) = R.flow;
            app.flowPerHeartCycle_vol(lin) = sum(R.flow) * app.timeres / 1000;

            % remember which frames were hand-edited, so the dialog shows them again next time
            if isfield(R,'manualFrames'), app.planeEdits{idx} = R.manualFrames(:)'; else, app.planeEdits{idx} = []; end

            app.visPlaneKey = [];       % planes/contours in the Maps tab must be rebuilt
            view3D_wParams(app);
            plotWaveforms(app);         % also redraws the highlight of the inspected point
            if isfield(R,'manualContour') && R.manualContour
                how = sprintf('hand-edited contour in %d frames', numel(R.manualFrames));
            else
                how = 'automatic contour';
            end
            fprintf('Plane/contour of centerline point %i updated (%s)\n', idx, how);
        end

        % Button pushed function: ResetFlowRotationButton
        function ResetFlowRotationButtonPushed(app, ~)
            % reset rotation/zoom of the flow-tab 3D view and clear the clicked-point
            % highlight (marker, value label, contour line and highlighted waveform)
            if isempty(app.flowPulsatile_vol) || isempty(app.branchActual)
                return
            end
            app.flowPickIdx = [];
            app.UpdatePlaneButton.Visible = 'off';
            app.ViewCurrentVectorsCheckBox.Visible = 'off';
            delete(findall(app.View3D_2,'Tag','flowPickVectors'));
            app.flowViewUserSet = false;
            app.View3D_2.CameraViewAngleMode = 'auto';
            plotWaveforms(app);
        end

        % Button pushed function: CheckcenterlinecalculateflowButton
        function CheckcenterlinecalculateflowButtonPushed(app, ~)
            % Grab the branches from user input, then perform aorta segmentation, check
            % the points/segmentation is correct, and calculate flow waveforms

            % parse points
            ptRange = str2double(app.BranchDropDown.Value);

            if strcmp(app.Branch2Label.Visible, 'on')
                ptRange = cat(1,ptRange,str2double(app.BranchDropDown_2.Value));
            end
            if strcmp(app.Branch3Label.Visible, 'on')
                ptRange = cat(1,ptRange,str2double(app.BranchDropDown_3.Value));
            end
            if strcmp(app.Branch4Label.Visible, 'on')
                ptRange = cat(1,ptRange,str2double(app.BranchDropDown_4.Value));
            end

            idx = [];
            %  extract branches, if flip checkbox on, flip the centerline
            for b = 1:numel(ptRange)
                tmpIdx = find(app.branchList(:,4)==ptRange(b));
                % flip everything as default
                tmpIdx = flip(tmpIdx,1);
                switch b
                    case 1
                        if app.FlipBranch1.Value
                            tmpIdx = flip(tmpIdx,1);
                        end
                    case 2
                        if app.FlipBranch1_2.Value
                            tmpIdx = flip(tmpIdx,1);
                        end
                    case 3
                        if app.FlipBranch1_3.Value
                            tmpIdx = flip(tmpIdx,1);
                        end
                    case 4
                        if app.FlipBranch1_4.Value
                            tmpIdx = flip(tmpIdx,1);
                        end
                end
                idx = cat(1,idx,tmpIdx);
            end

            tmpBranch = flipud(app.branchList(idx,1:3));

            % Initial spline fit at default smoothing
            planeWidth = round(str2double(app.PlaneWidth.Value)/mean(app.pixdim)/2);
            [app.branchActual, Tangent_V] = app.fitCenterlineSpline(tmpBranch, 10);

            reset3DSegmentationAndCenterline(app);
            line(app.View3D_2, app.branchActual(:,2), app.branchActual(:,1), app.branchActual(:,3), ...
                'Color','g','Marker','*','MarkerSize',12,'LineStyle','none');
            viewPlanesIn3D(app.View3D_2, Tangent_V, planeWidth, app.branchActual,1,'k');

            choice = choosedialog;

            switch choice
                case 0
                    msgbox('Change selected branch numbers')
                    reset3DSegmentationAndCenterline(app);
                    return;

                case 3  % pick start/end points, then tune and calculate
                    currSeg_pick = app.getCurrentSeg(app.SegTimeframeSpinner.Value);
                    currSeg_sm   = smooth3(double(currSeg_pick));

                    % Build figure matching reset3DSegmentationAndCenterline style
                    % centered on the screen (the default position can lie partly above it)
                    scrPick = get(groot, 'ScreenSize');
                    wPick = min(900, scrPick(3) - 80);
                    hPick = min(780, scrPick(4) - 140);
                    fig_pick = figure('Name','Pick centerline: click START then END, press Enter when done', ...
                        'Color','w', 'NumberTitle','off', ...
                        'Position', [scrPick(1) + (scrPick(3) - wPick)/2, scrPick(2) + (scrPick(4) - hPick)/2, wPick, hPick]);
                    ax_pick = axes(fig_pick);
                    hold(ax_pick,'on');

                    hpatch_pick = patch(ax_pick, isosurface(currSeg_sm, 0.5), 'FaceAlpha', 0.20);
                    reducepatch(hpatch_pick, 0.6);
                    set(hpatch_pick, 'FaceColor',[0.7 0.7 0.7], 'EdgeColor','none', 'PickableParts','none');

                    axis(ax_pick,'vis3d','off');
                    colormap(ax_pick,'colorcube');
                    camlight(ax_pick); lighting(ax_pick,'gouraud');
                    view(ax_pick, [0 0 -1]);
                    daspect(ax_pick, [1 1 1]);
                    camorbit(ax_pick, app.rotAngles(2), app.rotAngles(1), [1 1 0]);
                    title(ax_pick, 'Building skeleton...');
                    drawnow;

                    % Build skeleton first so we can snap clicks to it immediately
                    skel = bwskel(logical(currSeg_pick));
                    [idx_x, idx_y, idx_z] = ind2sub(size(skel), find(skel));
                    skel_pts = [idx_x, idx_y, idx_z];

                    if isempty(skel_pts)
                        close(fig_pick);
                        msgbox('Skeleton is empty — try a larger/smoother segmentation.','Error','error');
                        return;
                    end

                    % Collect clicks one at a time using ax.CurrentPoint for 3D snapping.
                    % ax.CurrentPoint is a 2x3 matrix [near; far] in TRUE 3D data
                    % coordinates, updated on every click regardless of camorbit rotation.
                    % We find the skeleton point with minimum distance to this pick ray.
                    disp('Click START point, then END point...');
                    clicks_idx = zeros(1,2);
                    hClickPts = gobjects(2,1);
                    clr        = [0 1 1; 1 0 1];   % cyan = start, magenta = end

                    % skel_pts is [row col slice] = [plot-Y plot-X plot-Z]
                    % convert to plot-space for ray distance: [X Y Z] = [col row slice]
                    skel_XYZ = [skel_pts(:,2), skel_pts(:,1), skel_pts(:,3)];

                    for nClick = 1:2
                        if nClick == 1
                            title(ax_pick, 'Click START point (cyan)...');
                        else
                            title(ax_pick, 'Click END point (magenta)...');
                        end
                        drawnow;

                        % ginput(1) blocks until the user clicks; we discard its
                        % 2D return values and use ax.CurrentPoint instead.
                        ginput(1);
                        cp = ax_pick.CurrentPoint;   % [2 x 3]: near and far plane points

                        % Ray from near to far in 3D data (plot) coordinates
                        ray_origin = cp(1,:);              % [X Y Z] of near point
                        ray_dir    = cp(2,:) - cp(1,:);    % direction vector

                        % Find skeleton point with minimum distance to this ray
                        % dist = ||(p - o) - ((p-o)·d/|d|²)·d||
                        diff_pts = skel_XYZ - ray_origin;
                        t_vals   = (diff_pts * ray_dir') / (ray_dir * ray_dir');
                        closest  = ray_origin + t_vals .* ray_dir;
                        dist3d   = sqrt(sum((skel_XYZ - closest).^2, 2));
                        [~, nearest] = min(dist3d);
                        clicks_idx(nClick) = nearest;

                        % Show snapped marker at its true 3D position
                        sp = skel_pts(nearest,:);   % [row, col, slice]
                        hClickPts(nClick) = scatter3(ax_pick, ...
                            sp(2), sp(1), sp(3), ...   % [col, row, slice] = [X, Y, Z]
                            120, clr(nClick,:), 'filled', 'MarkerEdgeColor','k');
                        drawnow;
                    end

                    start_idx = clicks_idx(1);
                    end_idx   = clicks_idx(2);

                    % Build graph over skeleton voxels
                    offsets = [];
                    for dx = -1:1;
                        for dy = -1:1;
                            for dz = -1:1
                                if ~(dx==0 && dy==0 && dz==0)
                                    offsets = [offsets; dx dy dz]; %#ok<AGROW>
                                end
                            end
                        end
                    end

                    lin_idx  = sub2ind(size(skel), skel_pts(:,1), skel_pts(:,2), skel_pts(:,3));
                    node_map = containers.Map(lin_idx, 1:length(lin_idx));
                    edges_i = []; edges_j = []; weights = [];
                    for i = 1:length(lin_idx)
                        pt = skel_pts(i,:);
                        for k = 1:size(offsets,1)
                            nb = pt + offsets(k,:);
                            if all(nb >= 1) && nb(1)<=size(skel,1) && ...
                                    nb(2)<=size(skel,2) && nb(3)<=size(skel,3)
                                if skel(nb(1),nb(2),nb(3))
                                    n_lin = sub2ind(size(skel),nb(1),nb(2),nb(3));
                                    if isKey(node_map, n_lin)
                                        edges_i(end+1) = i;    %#ok<AGROW>
                                        edges_j(end+1) = node_map(n_lin); %#ok<AGROW>
                                        weights(end+1) = norm(offsets(k,:)); %#ok<AGROW>
                                    end
                                end
                            end
                        end
                    end
                    G = graph(edges_i, edges_j, weights);
                    path_nodes  = shortestpath(G, start_idx, end_idx);
                    centerline  = skel_pts(path_nodes, :);

                    if isempty(centerline) || size(centerline,1) < 3
                        close(fig_pick);
                        msgbox('Could not find a path between points — try different locations.','Error','error');
                        return;
                    end

                    % Smooth via spline then let user tune interactively
                    [app.branchActual, Tangent_V] = app.fitCenterlineSpline(centerline, 10);
                    [app.branchActual, Tangent_V, accepted] = ...
                        app.tuneSplineInteractive(centerline, app.branchActual, Tangent_V, planeWidth);

                    if ~accepted
                        close(fig_pick);
                        reset3DSegmentationAndCenterline(app);
                        return;
                    end
                    close(fig_pick);

                    % Update the 3D view then run flow calculation
                    reset3DSegmentationAndCenterline(app);
                    line(app.View3D_2, app.branchActual(:,2), app.branchActual(:,1), app.branchActual(:,3), ...
                        'Color','g','Marker','*','MarkerSize',12,'LineStyle','none');
                    app.runFlowCalculation(Tangent_V, planeWidth);
                    return;

                case 1
                    % Let user tune the smoothing before committing
                    [app.branchActual, Tangent_V, accepted] = ...
                        app.tuneSplineInteractive(tmpBranch, app.branchActual, Tangent_V, planeWidth);
                    if ~accepted
                        reset3DSegmentationAndCenterline(app);
                        return;
                    end
                    app.runFlowCalculation(Tangent_V, planeWidth);
                    return;
            end
        end

        % -----------------------------------------------------------------
        % HELPER: fit a cubic spline to raw branch points.
        % percSpacing controls how many knots are used (1=dense, 50=coarse).
        % -----------------------------------------------------------------
        function [branchOut, tangentOut] = fitCenterlineSpline(app, rawPts, percSpacing) %#ok<INUSL>
            if size(rawPts,1) > 5 && percSpacing < 100
                nKnots = max(2, round(size(rawPts,1) * percSpacing / 100));
                ptSkip = round(linspace(1, size(rawPts,1), nKnots));
                curve  = cscvn(rawPts(ptSkip,:)');
            else
                curve  = cscvn(rawPts');
            end
            t        = linspace(0, curve.breaks(end), size(rawPts,1));
            branchOut  = fnval(curve, t)';
            tangentOut = normalize(fnval(fnder(curve), t)', 2, 'norm');
        end

        % -----------------------------------------------------------------
        % INTERACTIVE SPLINE TUNER
        % Shows the 3D surface, spline fit, and cross-sectional planes.
        % The user moves a slider to adjust smoothing and clicks Accept.
        % Returns the accepted branchActual, Tangent_V, and a flag.
        % -----------------------------------------------------------------
        function [branchOut, tangentOut, accepted] = ...
                tuneSplineInteractive(app, rawPts, branchIn, tangentIn, planeWidth)

            branchOut  = branchIn;
            tangentOut = tangentIn;
            accepted   = false;

            currSeg = app.getCurrentSeg(1);

            % --- build figure -------------------------------------------
            fig = figure('Name', 'Adjust spline smoothing — then Accept or Cancel', ...
                'Color','w', 'NumberTitle','off', ...
                'Position', [100 100 900 780]);

            % 3D axes — slightly taller to make room for two sliders
            ax3d = axes(fig, 'Units','normalized', 'Position',[0.05 0.22 0.90 0.69]);
            hold(ax3d,'on');

            % Segmentation surface (background, static)
            hSurf = patch(ax3d, isosurface(smooth3(double(currSeg)), 0.5));
            isonormals(smooth3(double(currSeg)), hSurf);
            hSurf.FaceColor = [0.7 0.7 0.7];
            hSurf.EdgeColor = 'none';
            hSurf.FaceAlpha = 0.15;
            hSurf.PickableParts = 'none';

            % Centerline line (updated on slider change)
            hLine  = plot3(ax3d, branchIn(:,2), branchIn(:,1), branchIn(:,3), 'g-', 'LineWidth', 2.5);
            hStart = scatter3(ax3d, branchIn(1,2),   branchIn(1,1),   branchIn(1,3),   80,'c','filled');
            hEnd   = scatter3(ax3d, branchIn(end,2), branchIn(end,1), branchIn(end,3), 80,'m','filled');

            daspect(ax3d,[1 1 1]); axis(ax3d,'tight','off');
            camlight(ax3d); lighting(ax3d,'gouraud');
            view(ax3d,[0 0 -1]);
            camorbit(ax3d,app.rotAngles(2),app.rotAngles(1),[1 1 0]);
            legend(ax3d, {'Surface','Centerline','Start','End'}, 'Location','best');
            % instructions: a fixed text box (an axes title would move with the 3D view)
            uicontrol(fig, 'Style','text', 'Units','normalized', ...
                'Position',[0.01 0.925 0.98 0.065], 'BackgroundColor','w', ...
                'HorizontalAlignment','left', 'FontSize',11, ...
                'String',{'Adjust the sliders, then click Accept.', ...
                'Check that the planes are orthogonal to the centerline: left-drag = rotate | middle- or shift-drag = pan | wheel = zoom | double-click = reset view'});
            enable3DShortcuts(ax3d);   % same mouse shortcuts as the 3D views of the app (rotate, pan, zoom)

            % --- slider row 1: smoothing --------------------------------
            uicontrol(fig, 'Style','text', 'Units','normalized', ...
                'Position',[0.05 0.14 0.20 0.05], 'String','Smoothing (%):', ...
                'FontSize',12, 'BackgroundColor','w', 'HorizontalAlignment','right');
            curSmooth = 10;
            hSliderSmooth = uicontrol(fig, 'Style','slider', 'Units','normalized', ...
                'Position',[0.26 0.14 0.50 0.05], ...
                'Min',1, 'Max',50, 'Value',curSmooth, 'SliderStep',[1/49, 5/49]);
            hSmoothLbl = uicontrol(fig, 'Style','text', 'Units','normalized', ...
                'Position',[0.77 0.14 0.10 0.05], ...
                'String',sprintf('%d%%', curSmooth), 'FontSize',12, 'BackgroundColor','w');

            % --- slider row 2: plane spacing ----------------------------
            uicontrol(fig, 'Style','text', 'Units','normalized', ...
                'Position',[0.05 0.07 0.20 0.05], 'String','Plane spacing:', ...
                'FontSize',12, 'BackgroundColor','w', 'HorizontalAlignment','right');
            curStep = 5;
            hSliderStep = uicontrol(fig, 'Style','slider', 'Units','normalized', ...
                'Position',[0.26 0.07 0.50 0.05], ...
                'Min',1, 'Max',20, 'Value',curStep, 'SliderStep',[1/19, 3/19]);
            hStepLbl = uicontrol(fig, 'Style','text', 'Units','normalized', ...
                'Position',[0.77 0.07 0.10 0.05], ...
                'String',sprintf('every %d', curStep), 'FontSize',12, 'BackgroundColor','w');

            % --- Accept / Cancel buttons --------------------------------
            hAccept = uicontrol(fig, 'Style','pushbutton', 'Units','normalized', ...
                'Position',[0.60 0.01 0.18 0.06], 'String','Accept', ...
                'FontSize',14, 'FontWeight','bold', 'BackgroundColor',[0.3 0.8 0.3]);
            hCancel = uicontrol(fig, 'Style','pushbutton', 'Units','normalized', ...
                'Position',[0.80 0.01 0.15 0.06], 'String','Cancel', ...
                'FontSize',14, 'BackgroundColor',[0.9 0.4 0.4]);

            % State
            state.branch       = branchIn;
            state.tangent      = tangentIn;
            state.accepted     = false;
            state.planeHandles = gobjects(0);

            % Draw initial planes
            state = redrawPlanes(state, branchIn, tangentIn, curStep);
            legend(ax3d, {'Surface','Centerline','Start','End'}, 'Location','best');

            % Callbacks
            hSliderSmooth.Callback = @(src,~) onSmoothChanged(src);
            hSliderStep.Callback   = @(src,~) onStepChanged(src);
            hAccept.Callback       = @(~,~)   setDone(true);
            hCancel.Callback       = @(~,~)   setDone(false);

            function onSmoothChanged(src)
                perc = round(src.Value);
                hSmoothLbl.String = sprintf('%d%%', perc);
                [b, tv] = app.fitCenterlineSpline(rawPts, perc);
                state.branch  = b;
                state.tangent = tv;
                set(hLine, 'XData',b(:,2), 'YData',b(:,1), 'ZData',b(:,3));
                set(hStart,'XData',b(1,2),   'YData',b(1,1),   'ZData',b(1,3));
                set(hEnd,  'XData',b(end,2), 'YData',b(end,1), 'ZData',b(end,3));
                state = redrawPlanes(state, b, tv, round(hSliderStep.Value));
                legend(ax3d, {'Surface','Centerline','Start','End'}, 'Location','best');
                drawnow;
            end

            function onStepChanged(src)
                step = round(src.Value);
                hStepLbl.String = sprintf('every %d', step);
                state = redrawPlanes(state, state.branch, state.tangent, step);
                legend(ax3d, {'Surface','Centerline','Start','End'}, 'Location','best');
                drawnow;
            end

            function st = redrawPlanes(st, b, tv, step)
                if ~isempty(st.planeHandles)
                    delete(st.planeHandles(isvalid(st.planeHandles)));
                end
                childBefore = ax3d.Children;
                viewPlanesIn3D(ax3d, tv, planeWidth, b, step,'k');
                st.planeHandles = setdiff(ax3d.Children, childBefore);
            end

            function setDone(ok)
                state.accepted = ok;
                uiresume(fig);
            end

            uiwait(fig);

            if ishandle(fig)
                branchOut  = state.branch;
                tangentOut = state.tangent;
                accepted   = state.accepted;
                close(fig);
            end
        end

        % -----------------------------------------------------------------
        % HELPER: run flow calculation after centerline is finalised.
        % Shared by case 1 (accept) and case 3 (point-picked centerline).
        % -----------------------------------------------------------------
        function runFlowCalculation(app, Tangent_V, planeWidth)
            clc;
            % calculate aorta segmentation, if not already available
            if ~app.isSegmentationLoaded
                x = round(app.branchActual(:,1));
                y = round(app.branchActual(:,2));
                z = round(app.branchActual(:,3));
                index = sub2ind(size(app.segment),x,y,z);
                g = zeros(size(app.segment));
                g(index) = 1;

                se = strel('sphere',4);
                app.aorta_seg = smooth3(imdilate(g,se));
            end

            % Build time-resolved segmentation
            if app.isTimeResolvedSeg
                aortaSeg_timeResolved = app.aorta_seg;
            else
                aortaSeg_timeResolved = zeros([size(app.angio) app.nframes]);
                currSeg = app.getCurrentSeg(1);
                if ~app.isSegmentationLoaded
                    currSeg = app.segment;
                end
                for j = 1:app.nframes
                    aortaSeg_timeResolved(:,:,:,j) = currSeg;
                end
            end

            % Calculate flow
            displayWaitBar = true;
            % Store the vessel tangent (plane normal)
            app.vesselTangent = Tangent_V;
            app.planeEdits = {};        % new flow calculation: no hand-edited contours (saved vessels are kept)

            [app.flowPerHeartCycle_vol, app.flowPulsatile_vol, app.contours, app.tangent_V, app.area_val, ...
                xf, yf, zf] = ...
                params_timeResolved(app.branchActual, app.angio, app.MAG, app.v, app.nframes, app.pixdim, ...
                aortaSeg_timeResolved, app.isSegmentationLoaded, app.isTimeResolvedSeg, ...
                Tangent_V, planeWidth, displayWaitBar);
            % Store plane coordinates for reuse in visualization (avoids re-running obliqueslice)
            app.contourCoords.x = xf;
            app.contourCoords.y = yf;
            app.contourCoords.z = zf;
            app.contourCoords.planeWidth = planeWidth;
            % Also store frame-1 segmentation mask at each plane for seed point extraction
            app.contourCoords.seg       = app.contours(:,:,1);
            app.flowPerHeartCycle_vol = app.flowPerHeartCycle_vol*app.timeres/1000;

            relocateVessels(app);        % saved vessels: find them on this centerline
            updateVesselDropDown(app);

            % Enable flow-dependent UI
            app.DisplayDistanceCheckbox.Enable = true;
            app.DisplayDistanceCheckbox.Visible = 'on';
            app.ParameterDropDown.Enable = true;
            app.ParameterDropDown.Visible = 'on';
            app.ParameterLabel.Visible = 'on';

            % Calculate cumulative distance along centerline
            branch = app.branchActual;
            vox = mean(app.pixdim);
            dist_vec = zeros(1, size(branch,1)-1);
            for i=2:size(branch,1)
                dist_vec(i-1) = norm(branch(i,:)-branch(i-1,:))*vox;
            end
            app.FullBranchDistance = round([0 cumsum(dist_vec)],1);
            if app.DisplayDistanceCheckbox.Value
                app.PWVPoints.Value = [num2str(app.FullBranchDistance(1)) ': ' ...
                    num2str(app.FullBranchDistance(length(branch)))];
                app.PWVPointsLabel.Text = ['PWV dist (mm) [' num2str(app.FullBranchDistance(1)) ':' ...
                    num2str(app.FullBranchDistance(length(branch))) ']'];
            else
                app.PWVPoints.Value = ['5: ' num2str(length(app.branchActual)-4)];
                app.PWVPointsLabel.Text = ['PWV Points [5:' num2str(length(app.branchActual)) ']'];
            end
            CalculatePWVButtonPushed(app, []);

            % View results (new geometry: drop any stored camera / highlighted point)
            app.flowViewUserSet = false;
            app.flowPickIdx = [];
            app.UpdatePlaneButton.Visible = 'off';
            app.ViewCurrentVectorsCheckBox.Visible = 'off';
            delete(findall(app.View3D_2,'Tag','flowPickVectors'));
            view3D_wParams(app);
            plotWaveforms(app);

            % Update maps tab
            app.VisOptionsDropDown.Items = {'None','segmentation','slice-wise','centerline contours'};
            app.VisOptionsApp.VisPts.Value = ['5:10:' num2str(length(app.branchActual)-4)];
            app.VisOptionsApp.VisPts_Label.Text = sprintf('contour points\n[1:%i]',length(app.branchActual));
        end


        % Button pushed function: PlotWaveformsButton
        function PlotWaveformsButtonPushed(app, ~)
            plotWaveforms(app);
        end

        % Button pushed function: CalculatePWV
        function CalculatePWVButtonPushed(app, ~)
            cla(app.PWVCalcDisplay)
            % grab waveforms
            x = round(app.branchActual(:,1));
            y = round(app.branchActual(:,2));
            z = round(app.branchActual(:,3));
            index = sub2ind(size(app.segment),x,y,z);
            waveforms = app.flowPulsatile_vol(index,:);

            % parse points
            str = app.PWVPoints.Value;
            if app.DisplayDistanceCheckbox.Value
                % convert distance to points
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                ptRange = minIdx:minIdx2;
            else
                ptRange = str2num(str);
            end
            waveforms = waveforms(ptRange,:);

            % grab PWV calc type: 1 is cross correlation, 2 is Wavelet, 3 is
            % maximum likelihood estimation
            % can be updated with update to calc_pwv
            switch app.PWVType.Value
                case 'Cross-correlation'
                    PWVcalctype = 1;
                    if numel(ptRange) < 3
                        errordlg('Need at least 3 points for cross-correlation PWV calculation')
                        return;
                    end
                case 'Wavelet'
                    PWVcalctype = 2;
                    if numel(ptRange) < 3
                        errordlg('Need at least 3 points for Wavelet PWV calculation')
                        return;
                    end
                case 'Maximum likelihood'
                    PWVcalctype = 3;
                case 'Jarvis XCorr'
                    PWVcalctype = 4;
                    if numel(ptRange) < 3
                        errordlg('Need at least 3 points for cross-correlation PWV calculation')
                        return;
                    end
            end

            % pass data into calc_pwv
            branch = app.branchActual(ptRange,:);
            vox = mean(app.pixdim);
            for i=2:size(branch,1)
                dist_vec(i-1) = norm(branch(i,:)-branch(i-1,:))*vox;
            end
            % total distance along centerline
            if PWVcalctype == 3 % max likelihood needs the 'zero' distance
                dist_total = [0 cumsum(dist_vec)];
            else
                dist_total = cumsum(dist_vec);
            end

            if PWVcalctype == 4     % Jarvis method, interpolate to 1 mm distances
                % interpolate waveforms to 1 mm resolution to extract
                % equally spaced waveforms
                xq = min(dist_total):ceil(max(dist_total));
                waveforms = interp1([0 dist_total],waveforms,xq,'spline');

                % and then take every 4th waveform for PWV calculation, 4
                % mm separation
                waveforms = waveforms(1:4:end,:);
                dist_total = xq(1:4:end);
            end


            if PWVcalctype < 3

                % calculate PWV using the delay times using xcorrelation
                [D,fitObject, R, dist_total2] = calc_pwv(waveforms,dist_total,app.timeres,PWVcalctype,app.area_val(ptRange));
                % the PWV, 1/slope of fit
                PWV = 1/fitObject(1);
                % the R2 of the fit
                app.R2 = R(2).*R(2);

                y1 = polyval(fitObject,dist_total2,'r');

                % plot and display slope
                cla(app.PWVCalcDisplay)
                scatter(app.PWVCalcDisplay,dist_total2,D,'.k','SizeData',75);
                hold(app.PWVCalcDisplay,'on');
                plot(app.PWVCalcDisplay,dist_total2,y1,'b','LineWidth',2);
                legend(app.PWVCalcDisplay,'delays','linear fit','Location','Northwest')
                app.PWVCalcDisplay.XLabel.String = 'distance (mm)';
                switch PWVcalctype
                    case 1
                        str = 'cross-corr delay (ms)';
                        app.PWVCalcDisplay.YLim = [0 max(D)+1];
                    case 2
                        str = 'wavelet delay (ms)';
                        app.PWVCalcDisplay.YLim = [0 max(D)+1];
                end
                app.PWVDisplayTitle_2.Text = ['R' char(178)];
                app.PWVCalcDisplay.YLabel.String = str;
                title(app.PWVCalcDisplay,'')
            elseif PWVcalctype == 3 % directly calculate PWV using maximum likelihood

                % distance in meters
                d = dist_total'/1000;

                % time res in seconds
                tRes = app.timeres/1000;

                % to follow Anders/Cecilia code, convert to velocity
                pwv0 = 10; %initial guess
                tempArea = double(mean(app.area_val(ptRange,:),2));
                vel = double(detrend(waveforms'./repmat(tempArea,1,app.nframes)','constant')'); % converted to average velocity
                scaling = 1./std(vel(:,:),[],2);
                vsc = vel.*repmat(scaling,1,app.nframes);
                mean_flow = mean(vsc);
                inParams=[randn(1,app.nframes), pwv0]; %
                fun1=@(inParams)PWVest3_share(inParams,d,vsc,tRes,tempArea./(scaling.^2));
                options = optimset('Display','iter', 'TolCon', 1e-7, 'TolX', 1e-7, 'TolFun', 1e-7,'DiffMinChange', 1e-3);
                [params,exitflag,output] = fminunc(fun1,inParams, options);
                PWV = params(end);

                card_time = [0:app.nframes-1]*app.timeres;
                cla(app.PWVCalcDisplay)
                plot(app.PWVCalcDisplay,card_time,mean_flow,'k','LineWidth',2);
                hold(app.PWVCalcDisplay,'on');
                plot(app.PWVCalcDisplay,card_time,params(1:end-1),'b','LineWidth',2);
                app.PWVCalcDisplay.YLim = [min([params(1:end-1) mean_flow]) ...
                    max([params(1:end-1) mean_flow])];
                legend(app.PWVCalcDisplay,'initial guess','final waveform','Location','Northeast')
                app.PWVCalcDisplay.XLabel.String = 'cardiac time (ms)';
                app.PWVCalcDisplay.YLabel.String = 'velocity wave (a.u.)';
                app.R2 = [];        % no R2 needed for the method
                title(app.PWVCalcDisplay,'')
            else    % Jarvis cross-correlation method over all points

                clear tempPWV R2tmp
                for chk = 1:size(waveforms,1)
                    % simply circshift
                    ww2 = circshift(waveforms,chk-1,1);

                    currDist = circshift(dist_total(2:end),chk-1);
                    currDist = 4 + abs(currDist - currDist(1));

                    % pass data into calc_pwv
                    % calculate PWV using the delay times
                    [D,fitObject, R, ~] = calc_pwv(ww2,currDist,app.timeres,1,app.area_val(ptRange));

                    tempPWV(chk) = 1/fitObject(1);
                    % how good is the fit? calculate R
                    R2tmp(chk) = R(2).*R(2);

                end

                %                 % only keep tempPWV with R^2 > 0.5
                %                 idx = find(R2tmp>0.5);
                idx = find(ones(size(R2tmp)));

                % if data is normal, take the mean, otherwise take the median
                isNORM = adtest(tempPWV(tempPWV(idx)>0));
                if isNORM
                    PWV = mean(tempPWV(tempPWV(idx)>0));
                    app.R2 = std(tempPWV(tempPWV(idx)>0));
                    app.PWVDisplayTitle_2.Text = 'stdev';
                    addstr = 'normal distribution, use mean';
                else
                    PWV = median(tempPWV(tempPWV(idx)>0));
                    app.R2 = iqr(tempPWV(tempPWV(idx)>0));
                    app.PWVDisplayTitle_2.Text = 'iqr';
                    addstr = 'non-normal distribution, use median';
                end

                % display results
                cla(app.PWVCalcDisplay)
                scatter(app.PWVCalcDisplay,dist_total(idx),tempPWV(idx),'.k','SizeData',75);
                hold(app.PWVCalcDisplay,'on');
                yline(app.PWVCalcDisplay,PWV,'r--','LineWidth',2);
                xlim(app.PWVCalcDisplay, [0 max(dist_total)])
                ylim(app.PWVCalcDisplay, [min(tempPWV) max(tempPWV)])
                ylabel(app.PWVCalcDisplay, 'PWV (m/s)')
                app.PWVCalcDisplay.XLabel.String = 'distance (mm)';
                title(app.PWVCalcDisplay, addstr)
                legend(app.PWVCalcDisplay,'PWV over vessel','final PWV','location','northeast')
            end
            app.PWVDisplay.Value = sprintf('%1.2f', PWV);
            app.R2Display.Value = sprintf('%0.3f', app.R2);

            % if 'find best fit' checked, repeat PWV measurements across the
            % 20 closest starting points
            if app.findBestFit_checkbox.Value && PWVcalctype < 3
                nChks = 20;
                Chks = min(ptRange)-nChks/2:min(ptRange)+nChks/2; Chks(Chks<1) = [];
                count = 0;
                for chk = Chks
                    count = count+1;
                    tmpPtRange = chk:max(ptRange);
                    waveforms = app.flowPulsatile_vol(index,:);
                    % pass data into calc_pwv
                    branch = app.branchActual(tmpPtRange,:);
                    clear dist_vec
                    for i=2:size(branch,1)
                        dist_vec(i-1) = norm(branch(i,:)-branch(i-1,:))*vox;
                    end
                    [~,fitObject, R, ~] = calc_pwv(waveforms(tmpPtRange,:),cumsum(dist_vec),app.timeres,PWVcalctype,app.area_val(ptRange));
                    tempPWV(count) = 1/fitObject(1);
                    tempR2(count) = R(2).*R(2);
                end

                [R,I] = max(tempR2);
                PWV = tempPWV(I);
            end

            view3D_wParams(app);
            plotWaveforms(app);

            if app.findBestFit_checkbox.Value && PWVcalctype < 3
                % inform of the best fit
                msgbox(sprintf('Best fit found for starting point=%i; R^2=%0.3f; PWV=%1.2f m/s', Chks(I), R, PWV), 'Best fit','replace')
                app.findBestFit_checkbox.Value = 0;
            end
        end

        % Button pushed function: SaveResultsCallback
        function SaveResultsCallbackButtonPushed(app, ~)

            savePrefix = app.SaveName.Value;
            saveFolder = fullfile(app.directory, 'PWV_results'); mkdir(saveFolder);
            saveName =  fullfile(saveFolder, savePrefix);

            % is DisplayDistance, convert to true points for saving
            if app.DisplayDistanceCheckbox.Value
                % convert distance to points
                str = app.PWVPoints.Value;
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                PWV = table(str2double(app.PWVDisplay.Value),{app.R2},{[num2str(minIdx) ':' num2str(minIdx2)]});
            else
                PWV = table(str2double(app.PWVDisplay.Value),{app.R2},{app.PWVPoints.Value});
            end

            PWV.Properties.VariableNames = {'PWV','R2','Save_Points'};
            writetable(PWV,[saveName '.xlsx'],'Sheet','PWV','WriteMode','overwritesheet');

            % save the waveforms too
            % grab waveforms
            x = round(app.branchActual(:,1));
            y = round(app.branchActual(:,2));
            z = round(app.branchActual(:,3));
            index = sub2ind(size(app.aorta_seg),x,y,z);
            waveforms = app.flowPulsatile_vol(index,:);
            netflows = app.flowPerHeartCycle_vol(index);
            str = app.PWVPoints.Value;
            if app.DisplayDistanceCheckbox.Value
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                ptRange = minIdx:minIdx2;
            else
                ptRange = str2num(str);
            end

            % save sheet with ptRange and distance
            tbl = array2table(cat(2,nan,app.FullBranchDistance(ptRange)));
            tbl.Properties.VariableNames = ["point number",string(ptRange)];
            writetable(tbl,[saveName '.xlsx'],'Sheet','distance (mm)','WriteMode','overwritesheet');

            waveforms = waveforms(ptRange,:);
            netflows = netflows(ptRange);
            card_time = (0:app.nframes-1)*app.timeres;
            tbl = array2table(cat(2,([card_time nan])',cat(2,waveforms,netflows)'));
            tbl.Properties.VariableNames = ["cardiac time(ms)",string(ptRange)];
            writetable(tbl,[saveName '.xlsx'],'Sheet','flow(ml per s)','WriteMode','overwritesheet');
            tbl = array2table(netflows');
            tbl.Properties.VariableNames = [string(ptRange)];
            writetable(tbl,[saveName '.xlsx'],'Sheet','net flow(ml per cycle)','WriteMode','overwritesheet');

            % save area
            tbl = array2table(cat(2,card_time',app.area_val(ptRange,:)'));
            tbl.Properties.VariableNames = ["cardiac time(ms)",string(ptRange)];
            writetable(tbl,[saveName '.xlsx'],'Sheet','area (cm^2)','WriteMode','overwritesheet');

            % grab and save image
            robot = java.awt.Robot();
            temp = app.FlowProcessingUIFigure.Position; % returns position as [left bottom width height]
            allMonPos = get(0,'MonitorPositions');
            curMon = find(temp(1)<(allMonPos(:,1)+allMonPos(:,3)),1,'first');
            curMonHeight = allMonPos(curMon,4)+1;
            pos = [temp(1) curMonHeight-(temp(2)+temp(4)) temp(3)-1 temp(4)]; % [left top width height].... UL X, UL Y, width, height
            rect = java.awt.Rectangle(pos(1),pos(2),pos(3),pos(4));
            cap = robot.createScreenCapture(rect);
            % Convert to an RGB image
            rgb = typecast(cap.getRGB(0,0,cap.getWidth,cap.getHeight,[],0,cap.getWidth),'uint8');
            imgData = zeros(cap.getHeight,cap.getWidth,3,'uint8');
            imgData(:,:,1) = reshape(rgb(3:4:end),cap.getWidth,[])';
            imgData(:,:,2) = reshape(rgb(2:4:end),cap.getWidth,[])';
            imgData(:,:,3) = reshape(rgb(1:4:end),cap.getWidth,[])';
            imwrite(imgData, [saveName '.tiff']);

            % save the processing information in a results struct
            results = [];
            results.directory = app.directory;
            results.segDirectory = app.segDirectory;
            results.branchActual = app.branchActual;
            results.segment = app.segment;
            results.flowPulsatile = app.flowPulsatile_vol;
            results.flowPerHeartCycle_vol = app.flowPerHeartCycle_vol;
            results.mask = app.mask;
            results.aorta_seg = app.aorta_seg;
            %             results.MAG = app.MAG;
            %             results.v = app.v;
            results.nframes = app.nframes;
            results.fov = app.fov;
            results.pixdim = app.pixdim;
            results.timeres = app.timeres;
            results.angio = app.angio;
            results.VENC = app.VENC;
            save([saveName '_results.mat'],'results','-v7.3')

            % inform of the saving
            msgbox(['results saved to ' saveName '.xlsx'], 'Saving complete','replace')
        end

        % Button pushed function: CropButton
        function CropButtonPushed(app, ~)
            if app.isSegmentationLoaded
                ct = 0;
                for ii = length(app.AxesX.Children)-1:-1:1
                    ct = ct+1;
                    img2(:,:,ct) = app.AxesX.Children(ii).AlphaData;
                end
            else
                img2 = [];
            end
            img = app.AxesX.Children(length(app.AxesX.Children),1).CData;
            maskSz = cropImage(app,img,img2);

            m_ystart = maskSz(2);m_ystop = maskSz(2)+maskSz(4);
            m_zstart = maskSz(1);m_zstop = maskSz(1)+maskSz(3);

            % crop info
            app.CropInfoTable.Data{2,1} = [num2str(m_ystart) ' to ' num2str(m_ystop)];
            app.CropInfoTable.Data{3,1} = [num2str(m_zstart) ' to ' num2str(m_zstop)];

            tempMask = zeros(size(img));tempMask(m_ystart:m_ystop,m_zstart:m_zstop) = 1;
            app.mask = app.mask.*repmat(permute(tempMask,[3 1 2]),[size(app.mask,1) 1 1]);

            % update angio and segmentation
            app.angio = app.angio.*app.mask;
            app.segment = app.segment.*app.mask;
            if (app.isSegmentationLoaded)
                app.aorta_seg = app.aorta_seg.*app.mask;
            else
                app.aorta_seg = app.segment;
            end

            updateMIPs(app);
            View3DSegmentation(app);
        end

        % Button pushed function: CropButton_2
        function CropButton_2Pushed(app, ~)
            if app.isSegmentationLoaded
                ct = 0;
                for ii = length(app.AxesX.Children)-1:-1:1
                    ct = ct+1;
                    img2(:,:,ct) = app.AxesY.Children(ii).AlphaData;
                end
            else
                img2 = [];
            end
            img = app.AxesY.Children(length(app.AxesY.Children),1).CData;
            maskSz = cropImage(app,img,img2);

            m_xstart = maskSz(2);m_xstop = maskSz(2)+maskSz(4);
            m_zstart = maskSz(1);m_zstop = maskSz(1)+maskSz(3);

            % crop info
            app.CropInfoTable.Data{1,1} = [num2str(m_xstart) ' to ' num2str(m_xstop)];
            app.CropInfoTable.Data{3,1} = [num2str(m_zstart) ' to ' num2str(m_zstop)];

            tempMask = zeros(size(img));tempMask(m_xstart:m_xstop,m_zstart:m_zstop) = 1;
            app.mask = app.mask.*repmat(permute(tempMask,[1 3 2]),[1 size(app.mask,2) 1]);

            % update angio and segmentation
            app.angio = app.angio.*app.mask;
            app.segment = app.segment.*app.mask;
            if (app.isSegmentationLoaded)
                app.aorta_seg = app.aorta_seg.*app.mask;
            else
                app.aorta_seg = app.segment;
            end

            updateMIPs(app);
            View3DSegmentation(app);
        end

        % Button pushed function: CropButton_3
        function CropButton_3Pushed(app, ~)
            if app.isSegmentationLoaded
                ct = 0;
                for ii = length(app.AxesZ.Children)-1:-1:1
                    ct = ct+1;
                    img2(:,:,ct) = app.AxesZ.Children(ii).AlphaData;
                end
            else
                img2 = [];
            end
            img = app.AxesZ.Children(length(app.AxesZ.Children),1).CData;
            maskSz = cropImage(app,img,img2);

            m_xstart = maskSz(2);m_xstop = maskSz(2)+maskSz(4);
            m_ystart = maskSz(1);m_ystop = maskSz(1)+maskSz(3);

            % crop info
            app.CropInfoTable.Data{1,1} = [num2str(m_xstart) ' to ' num2str(m_xstop)];
            app.CropInfoTable.Data{2,1} = [num2str(m_ystart) ' to ' num2str(m_ystop)];

            tempMask = zeros(size(img));tempMask(m_xstart:m_xstop,m_ystart:m_ystop) = 1;
            app.mask = app.mask.*repmat(tempMask,[1 1 size(app.mask,3)]);

            % update angio and segmentation
            app.angio = app.angio.*app.mask;
            app.segment = app.segment.*app.mask;
            if (app.isSegmentationLoaded)
                app.aorta_seg = app.aorta_seg.*app.mask;
            else
                app.aorta_seg = app.segment;
            end

            updateMIPs(app);
            View3DSegmentation(app);
        end

        % Button pushed function: FinishedCroppingButton
        function FinishedCroppingButtonPushed(app, ~)
            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FinishedCroppingButton.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            end
            View3DSegmentation(app);
        end

        % Button pushed function: ResetRotation
        function ResetRotationButtonPushed(app, ~)
            % update rotate angles
            app.rotAngles = [0 0];
            app.view3DPan = [0 0];
            app.removeCamPan(app.View3D);
            app.View3D.CameraViewAngleMode = 'auto';    % reset zoom too
            View3DSegmentation(app);
        end

        % Button pushed function: AddbranchButton
        function AddbranchButtonPushed(app, ~)
            % turn on branch 2 if not on
            if strcmp(app.Branch2Label.Visible, 'off')
                app.Branch2Label.Visible = 'on';
                app.BranchDropDown_2.Visible = 'on';
                app.FlipBranch1_2.Visible = 'on';
                app.deleteBranch2.Visible = 'on';
                % update items to remove branch 1
                currBranches = app.BranchDropDown.Value;
                idx=strcmp(currBranches,app.BranchDropDown.Items);
                app.BranchDropDown_2.Items = app.BranchDropDown.Items(~idx);
                % turn on branch 3
            elseif strcmp(app.Branch3Label.Visible,'off')
                app.Branch3Label.Visible = 'on';
                app.BranchDropDown_3.Visible = 'on';
                app.FlipBranch1_3.Visible = 'on';
                app.deleteBranch3.Visible = 'on';
                app.deleteBranch2.Visible = 'off';
                % update items to remove branch 1 and branch 2
                idx=strcmp(app.BranchDropDown.Value,app.BranchDropDown.Items) | ...
                    strcmp(app.BranchDropDown_2.Value,app.BranchDropDown.Items);
                app.BranchDropDown_3.Items = app.BranchDropDown.Items(~idx);
                % turn on branch 4
            elseif strcmp(app.Branch4Label.Visible,'off')
                app.Branch4Label.Visible = 'on';
                app.BranchDropDown_4.Visible = 'on';
                app.FlipBranch1_4.Visible = 'on';
                app.deleteBranch4.Visible = 'on';
                app.deleteBranch3.Visible = 'off';
                % update items to remove branch 1 and branch 2
                idx=strcmp(app.BranchDropDown.Value,app.BranchDropDown.Items) | ...
                    strcmp(app.BranchDropDown_2.Value,app.BranchDropDown.Items) | ...
                    strcmp(app.BranchDropDown_3.Value,app.BranchDropDown.Items);
                app.BranchDropDown_4.Items = app.BranchDropDown.Items(~idx);
            end
        end

        % Value changed function: AdjustthresholdSlider
        function AdjustthresholdSliderValueChanged(app, ~)
            value = app.AdjustthresholdSlider.Value;

            % update segmentation
            [muhat,sigmahat] = norm_fit(app.angio(:));

            app.segment = zeros(size(app.angio));
            app.segment(app.angio>muhat+value*sigmahat) = 1;
            app.segment = bwareaopen(app.segment,round(sum(app.segment(:)).*0.005),6); %The value at the end of the commnad in the minimum area of each segment to keep
            app.segment = imfill(app.segment,18,'holes'); % Fill in holes created by slow flow on the inside of vessels
            app.segment = single(app.segment);
            app.is3DChanged = 1;

            % update 3D isosurface view
            View3DSegmentation(app);
        end

        % Button pushed function: deleteBranch2
        function deleteBranch2ButtonPushed(app, ~)
            app.Branch2Label.Visible = 'off';
            app.BranchDropDown_2.Visible = 'off';
            app.FlipBranch1_2.Visible = 'off';
            app.deleteBranch2.Visible = 'off';
        end

        % Button pushed function: deleteBranch3
        function deleteBranch3ButtonPushed(app, ~)
            app.Branch3Label.Visible = 'off';
            app.BranchDropDown_3.Visible = 'off';
            app.FlipBranch1_3.Visible = 'off';
            app.deleteBranch3.Visible = 'off';
            app.deleteBranch2.Visible = 'on';
        end

        % Button pushed function: deleteBranch4
        function deleteBranch4ButtonPushed(app, ~)
            app.Branch4Label.Visible = 'off';
            app.BranchDropDown_4.Visible = 'off';
            app.FlipBranch1_4.Visible = 'off';
            app.deleteBranch4.Visible = 'off';
            app.deleteBranch3.Visible = 'on';
        end

        % Value changed function: DisplayDistanceCheckbox
        function DisplayDistanceCheckboxValueChanged(app, ~)
            value = app.DisplayDistanceCheckbox.Value;
            str = app.PWVPoints.Value;

            if value
                % grab distances
                ptRange = str2num(str);
                app.PWVPoints.Value = [num2str(app.FullBranchDistance(ptRange(1))) ': ' num2str(app.FullBranchDistance(ptRange(end)))];
                app.PWVPointsLabel.Text = ['Vessel dist (mm) [' num2str(app.FullBranchDistance(ptRange(1))) ':' num2str(app.FullBranchDistance(ptRange(end))) ']'];
            else
                % convert distance to points
                out = textscan(str,'%f %f','Delimiter',':');
                [~, minIdx] = min(abs(app.FullBranchDistance-out{1}));
                [~, minIdx2] = min(abs(app.FullBranchDistance-out{2}));
                ptRange = minIdx:minIdx2;
                app.PWVPoints.Value = [num2str(ptRange(1)) ': ' num2str(ptRange(end))];
                app.PWVPointsLabel.Text = ['PWV Points [' num2str(ptRange(1)) ':' num2str(ptRange(end)) ']'];
            end
            view3D_wParams(app);
            plotWaveforms(app);
        end

        % Value changed function: VesselDropDown
        function VesselDropDownValueChanged(app, ~)
            % go back to a vessel that was saved from the contour dialog
            k = find(strcmp({app.savedVessels.name}, app.VesselDropDown.Value), 1);
            if isempty(k), return, end
            goToVessel(app, k);
        end

        % Button pushed function: VesselsButton
        function VesselsButtonPushed(app, ~)
            openVesselsWindow(app);
        end

        function goToVessel(app, k)
            % highlight saved vessel k (its point on the current centerline, or the saved data)
            if planeEditorActive(app)
                try figure(app.planeEditor.fig); catch, end        % the dialog may be behind this window
                uialert(app.FlowProcessingUIFigure, 'Close the plane / contour dialog first (Apply or Cancel). It has been brought to the front.', 'Vessel');
                app.VesselDropDown.Value = '(select vessel)';
                return
            end
            v = app.savedVessels(k);
            if isfinite(v.idx) && v.idx >= 1 && v.idx <= size(app.branchActual,1)
                highlightFlowPoint(app, v.idx);         % also overlays the saved waveform
            else
                showSavedVesselOffCenterline(app, k);   % not on the current centerline: saved data only
                app.VesselDropDown.Value = v.name;
            end
        end

        function openVesselsWindow(app)
            % window with the list of saved vessels (check boxes to show several at once)
            if ~isempty(app.vesselsWin) && app.vesselsWin.isOpen()
                figure(app.vesselsWin.fig);
                return
            end
            hh = struct( ...
                'getVessels',    @() app.savedVessels, ...
                'setShow',       @(k, tf) app.setVesselShow(k, tf), ...
                'setAll',        @(tf) app.setAllVesselsShow(tf), ...
                'goTo',          @(k) app.goToVessel(k), ...
                'remove',        @(k) app.removeVessel(k), ...
                'exportChecked', @() app.exportCheckedVessels());
            app.vesselsWin = vesselsWindow(hh);
        end

        function refreshVesselsWindow(app)
            if ~isempty(app.vesselsWin) && app.vesselsWin.isOpen()
                app.vesselsWin.refresh();
            end
        end

        function setVesselShow(app, k, tf)
            app.savedVessels(k).show = logical(tf);
            drawSavedVessels(app);
            onVesselSourcesChanged(app);
        end

        function setAllVesselsShow(app, tf)
            for k = 1:numel(app.savedVessels), app.savedVessels(k).show = logical(tf); end
            drawSavedVessels(app);
            onVesselSourcesChanged(app);
        end

        function removeVessel(app, k)
            app.savedVessels(k) = [];
            updateVesselDropDown(app);
            drawSavedVessels(app);
            onVesselSourcesChanged(app);
        end

        function exportCheckedVessels(app)
            % one sheet per checked vessel
            vs = app.savedVessels;
            chk = find([vs.show]);
            if isempty(chk)
                uialert(app.FlowProcessingUIFigure, 'Check at least one vessel (column Show) to export.', 'Export');
                return
            end
            folder = pwd;
            if ~isempty(app.directory) && isfolder(app.directory), folder = app.directory; end
            [file, path] = uiputfile({'*.xlsx', 'Excel workbook (*.xlsx)'}, ...
                'Save the checked vessels to Excel (an existing file gets new sheets)', fullfile(folder, 'flow_waveforms.xlsx'));
            if isequal(file, 0), return, end
            filename = fullfile(path, file);
            try
                used = {};
                for k = chk
                    v = vs(k);
                    sh = regexprep(v.name, '[\\/?*\[\]:]', '_');
                    sh = sh(1:min(31, numel(sh)));
                    if any(strcmpi(used, sh))                     % two names that end up the same
                        v.name = sprintf('%s_%d', v.name(1:min(27, numel(v.name))), k);
                    end
                    used{end+1} = writeVesselExcel(filename, v); %#ok<AGROW>
                end
                uialert(app.FlowProcessingUIFigure, sprintf('Saved %d sheets to %s', numel(chk), filename), ...
                    'Saved', 'Icon', 'success');
            catch ME
                uialert(app.FlowProcessingUIFigure, ['Could not write the Excel file: ' ME.message], 'Export failed');
            end
        end

        function drawSavedVessels(app)
            % checked saved vessels: contour in the 3D view and waveform in the waveform plot, in
            % the colour of the vessel (waveform: flow, or mean velocity for the velocity parameters)
            ax3 = app.View3D_2;
            axW = app.WaveformsDisplay;
            delete(findall(ax3,'Tag','savedVesselShow'));
            delete(findall(axW,'Tag','savedVesselShow'));
            try legend(axW, 'off'); catch, end
            vs = app.savedVessels;
            if isempty(vs) || isempty(app.flowPulsatile_vol), return, end
            chk = find([vs.show]);
            if isempty(chk), return, end
            heldA = ishold(ax3);  hold(ax3,'on');
            heldW = ishold(axW);  hold(axW,'on');
            hl = gobjects(0);  nm = {};
            for k = chk
                v = vs(k);
                col = v.color;
                if numel(col) ~= 3, col = [0 0 0]; end
                if ~isempty(v.mask)
                    [~, tp] = max(v.flow);
                    tp = min(max(tp, 1), size(v.mask, 3));
                    [cx, cy, cz] = maskOutline3D(double(v.mask(:,:,tp)), double(v.Xr), double(v.Yc), double(v.Zs));
                    if ~isempty(cx)
                        plot3(ax3, cx, cy, cz, '-', 'Color', col, 'LineWidth', 3.5, ...
                            'Tag','savedVesselShow', 'HitTest','off', 'PickableParts','none');
                    end
                end
                if numel(v.center) == 3
                    text(ax3, v.center(2)+3, v.center(1), v.center(3), v.name, ...
                        'FontSize', 12, 'FontWeight','bold', 'Color', col, 'BackgroundColor','w', ...
                        'EdgeColor', col, 'Margin', 2, 'Interpreter','none', 'Clipping','off', ...
                        'Tag','savedVesselShow', 'HitTest','off', 'PickableParts','none');
                end
                if contains(app.ParameterDropDown.Value,'flow'), ws = v.flow; else, ws = v.meanV; end
                if ~isempty(ws)
                    hl(end+1) = plot(axW, v.time, ws, '-', 'Color', col, 'LineWidth', 3, ...
                        'Tag','savedVesselShow', 'PickableParts','none'); %#ok<AGROW>
                    nm{end+1} = v.name; %#ok<AGROW>
                end
            end
            if ~isempty(hl)
                try legend(axW, hl, nm, 'Location','best', 'Interpreter','none'); catch, end
            end
            if ~heldA, hold(ax3,'off'); end
            if ~heldW, hold(axW,'off'); end
        end

        function registerVessel(app, idx, name, R, info)
            % a vessel was saved (contour dialog, 'Save as vessel...'): remember its name, location,
            % plane, contour and waveforms
            vs = normalizeVessels(app, app.savedVessels);
            v = struct('name', name, 'idx', idx, 'center', double(info.center(:)'), ...
                'T', double(info.T(:)'), 'V2', double(info.V2(:)'), 'time', double(info.time(:)'), ...
                'flow', double(R.flow(:)'), 'meanV', double(R.meanV(:)'), 'area', double(R.area(:)'), ...
                'mask', logical(R.mask > 0.5), 'Xr', single(R.Xr), 'Yc', single(R.Yc), 'Zs', single(R.Zs), ...
                'source', {info.source(:)}, 'angle', info.angle, 'show', false, 'color', []);
            k = find(strcmp({vs.name}, name), 1);
            if isempty(k)
                k = numel(vs) + 1;
                v.color = vesselColor(app, k);
            else
                v.show = vs(k).show;  v.color = vs(k).color;          % saved again under the same name
            end
            vs(k) = v;
            app.savedVessels = vs;
            updateVesselDropDown(app);
            drawSavedVessels(app);
            app.VesselDropDown.Value = name;
            if v.show, onVesselSourcesChanged(app); end        % a shown vessel was saved again: new plane
        end

        function vs = normalizeVessels(app, vsIn)
            % saved vessels with all fields (older app states only have name and idx)
            tmpl = struct('name', '', 'idx', NaN, 'center', [], 'T', [], 'V2', [], 'time', [], ...
                'flow', [], 'meanV', [], 'area', [], 'mask', [], 'Xr', [], 'Yc', [], 'Zs', [], ...
                'source', {{}}, 'angle', [], 'show', false, 'color', []);
            vs = repmat(tmpl, 1, numel(vsIn));
            fn = fieldnames(tmpl);
            for i = 1:numel(vsIn)
                for j = 1:numel(fn)
                    if isfield(vsIn, fn{j}), vs(i).(fn{j}) = vsIn(i).(fn{j}); end
                end
                if isempty(vs(i).show), vs(i).show = false; end
                if numel(vs(i).color) ~= 3, vs(i).color = vesselColor(app, i); end
            end
        end

        function c = vesselColor(~, k)
            % colour of saved vessel number k
            P = [0.000 0.447 0.741; 0.850 0.325 0.098; 0.929 0.694 0.125; 0.494 0.184 0.556; ...
                 0.466 0.674 0.188; 0.301 0.745 0.933; 0.635 0.078 0.184; 0.250 0.250 0.250];
            c = P(mod(k - 1, size(P, 1)) + 1, :);
        end

        function relocateVessels(app)
            % after a new flow calculation: find the saved vessels on the new centerline (nearest
            % centerline point within 5 mm of the saved location); NaN = not on this centerline
            vs = normalizeVessels(app, app.savedVessels);
            if isempty(app.branchActual), app.savedVessels = vs; return, end
            vox = double(app.pixdim(1:3));
            vox = vox(:)';
            for i = 1:numel(vs)
                if isempty(vs(i).center), continue, end       % old state without location: keep the point number
                d = sqrt(sum(((double(app.branchActual(:,1:3)) - vs(i).center) .* vox).^2, 2));
                [dm, j] = min(d);
                if dm <= 5, vs(i).idx = j; else, vs(i).idx = NaN; end
            end
            app.savedVessels = vs;
        end

        function showSavedVesselOffCenterline(app, k)
            % a saved vessel that is not on the current centerline: show its saved location, contour
            % and waveform
            v = app.savedVessels(k);
            app.flowPickIdx = [];
            app.UpdatePlaneButton.Visible = 'off';
            app.ViewCurrentVectorsCheckBox.Visible = 'off';
            ax3 = app.View3D_2;
            delete(findall(ax3,'Tag','flowPickVectors'));
            delete(findall(ax3,'Tag','flowPick'));
            delete(findall(ax3,'Tag','flowPickText'));
            delete(findall(ax3,'Tag','flowPickContour'));
            col = [0.85 0 0.85];
            held = ishold(ax3); hold(ax3,'on');
            if numel(v.center) == 3
                plot3(ax3, v.center(2), v.center(1), v.center(3), 'o', 'MarkerSize',14, 'LineWidth',2.5, ...
                    'MarkerFaceColor',col, 'MarkerEdgeColor','k', 'Tag','flowPick', 'PickableParts','none');
                text(ax3, v.center(2)+3, v.center(1), v.center(3), v.name, ...
                    'FontSize',14, 'FontWeight','bold', 'Color','k', 'BackgroundColor','w', 'EdgeColor','k', ...
                    'Margin',3, 'HorizontalAlignment','left', 'Clipping','off', ...
                    'Tag','flowPickText', 'HitTest','off', 'PickableParts','none');
            end
            if ~isempty(v.mask)
                [cx, cy, cz] = maskOutline3D(double(v.mask(:,:,1)), double(v.Xr), double(v.Yc), double(v.Zs));
                if ~isempty(cx)
                    plot3(ax3, cx, cy, cz, '-', 'Color',[col 0.6], 'LineWidth',3, ...
                        'Tag','flowPickContour', 'HitTest','off', 'PickableParts','none');
                end
            end
            if ~held, hold(ax3,'off'); end
            applyCenterlineVisibility(app);

            axW = app.WaveformsDisplay;
            delete(findall(axW,'Tag','flowPickLine'));
            delete(findall(axW,'Tag','flowSavedLine'));
            held = ishold(axW); hold(axW,'on');
            if contains(app.ParameterDropDown.Value,'flow'), ws = v.flow; else, ws = v.meanV; end
            plot(axW, v.time, ws, '--', 'Color',col, 'LineWidth',3, 'Tag','flowSavedLine', 'PickableParts','none');
            if ~held, hold(axW,'off'); end
            title(axW, sprintf('%s: saved waveform (not on the current centerline)', v.name), 'FontSize',14);
        end

        function updateVesselDropDown(app)
            % list of saved vessels in the drop-down next to 'Parameter' (visible once there is one)
            names = {};
            if ~isempty(app.savedVessels), names = {app.savedVessels.name}; end
            app.VesselDropDown.Items = [{'(select vessel)'}, names];
            on = ~isempty(names) && ~isempty(app.flowPulsatile_vol);
            app.VesselDropDown.Visible = matlab.lang.OnOffSwitchState(on);
            app.VesselDropDown.Enable  = matlab.lang.OnOffSwitchState(on);
            app.VesselLabel.Visible    = matlab.lang.OnOffSwitchState(on);
            app.VesselsButton.Visible  = matlab.lang.OnOffSwitchState(on);
            app.VesselsButton.Enable   = matlab.lang.OnOffSwitchState(on);
            refreshVesselsWindow(app);
        end

        % Value changed function: ParameterDropDown
        function ParameterDropDownValueChanged(app, ~)
            view3D_wParams(app);
            plotWaveforms(app);
        end

        % Value changed function: TimeframeSpinner
        function TimeframeSpinnerValueChanged(app, ~)
            tk = tic;
            if contains(app.MapTime.Value,'resolved')
                if ~updateMapFast(app)       % only swap the data of the drawn map ...
                    viewMap(app);            % ... or redraw it completely
                end
            end
            tMap = toc(tk);
            % Use fast path when only the timeframe changed – skips all
            % appearance/geometry work that hasn't changed.
            tk = tic;
            updateVisualizationData(app);
            if app.isPlaying
                app.playTimes = app.playTimes + [tMap toc(tk)];
            end
        end

        % -----------------------------------------------------------------
        % PLAYBACK of the time frames (Maps tab): Play / Pause button and
        % the space bar. Frames are chosen from a wall clock, so when a
        % redraw is slower than the requested fps frames are DROPPED and the
        % playback keeps its real speed instead of lagging behind.
        % Every frame goes through TimeframeSpinnerValueChanged, i.e. exactly
        % the same (fast) path as stepping with the arrow keys.
        % -----------------------------------------------------------------
        function PlayButtonPushed(app, ~)
            togglePlayback(app);
        end

        function togglePlayback(app)
            % the button and the space bar can both react to one key press
            if ~isempty(app.playToggleTic) && toc(app.playToggleTic) < 0.25
                return
            end
            app.playToggleTic = tic;
            if app.isPlaying
                app.isPlaying = false;       % the running loop sees this and exits
            else
                playTimeframes(app);
            end
        end

        function stopPlayback(app)
            if ~isvalid(app), return, end
            app.isPlaying = false;
            try
                app.PlayButton.Text = 'Play';
            catch
            end
        end

        function playTimeframes(app)
            if app.isPlaying || app.nframes < 2, return, end
            app.isPlaying = true;
            app.PlayButton.Text = 'Pause';
            app.playTimes = [0 0];

            % freeze the current axis limits while playing (as in the GIF export),
            % so the views cannot jitter from frame to frame
            axVis = app.VisualizationPlot;  axMap = app.MapPlot;
            limVis = {axVis.XLim, axVis.YLim, axVis.ZLim};
            limMap = {axMap.XLim, axMap.YLim};
            oldModes = {axVis.XLimMode, axVis.YLimMode, axVis.ZLimMode, axMap.XLimMode, axMap.YLimMode};
            axVis.XLimMode = 'manual';  axVis.YLimMode = 'manual';  axVis.ZLimMode = 'manual';
            axMap.XLimMode = 'manual';  axMap.YLimMode = 'manual';
            guard = onCleanup(@() finishPlayback(app, oldModes)); %#ok<NASGU>

            nT     = app.TimeframeSpinner.Limits(2);   % nframes, or all windows of multi-cycle pathlines
            fps    = app.PlayFPSSpinner.Value;
            frame0 = app.TimeframeSpinner.Value;     % frame at the start of the clock
            shown  = frame0;                         % frame currently on screen
            nDrawn = 0;
            tDraw  = 0;
            tPlay  = tic;
            t0     = tic;

            while isvalid(app) && app.isPlaying
                if ~strcmp(app.TabGroup.SelectedTab.Title,'Maps')
                    break                            % never animate a hidden tab
                end

                % frame or speed changed by the user (arrow keys, typed value,
                % fps field): carry on from there
                cur    = app.TimeframeSpinner.Value;
                newFps = app.PlayFPSSpinner.Value;
                if cur ~= shown || newFps ~= fps
                    frame0 = cur;  shown = cur;  fps = newFps;  t0 = tic;
                end

                target = mod(frame0 - 1 + floor(toc(t0)*fps), nT) + 1;
                if target ~= shown
                    try
                        app.TimeframeSpinner.Value = target;
                        TimeframeSpinnerValueChanged(app);
                    catch ME
                        stopPlayback(app);
                        uialert(app.FlowProcessingUIFigure, ME.message, 'Playback stopped');
                        return
                    end
                    % redraws (e.g. axis 'tight' in viewMap) may reset the limits
                    if ~isequal(axVis.XLim, limVis{1}), axVis.XLim = limVis{1}; end
                    if ~isequal(axVis.YLim, limVis{2}), axVis.YLim = limVis{2}; end
                    if ~isequal(axVis.ZLim, limVis{3}), axVis.ZLim = limVis{3}; end
                    if ~isequal(axMap.XLim, limMap{1}), axMap.XLim = limMap{1}; end
                    if ~isequal(axMap.YLim, limMap{2}), axMap.YLim = limMap{2}; end
                    shown  = target;
                    nDrawn = nDrawn + 1;
                    tk = tic;
                    drawnow;                         % show it (also serves clicks / keys)
                    tDraw = tDraw + toc(tk);
                else
                    pause(0.002);                    % idle until the next frame is due
                end
            end

            % how fast could MATLAB really redraw? (helps to choose the fps)
            tEl = toc(tPlay);
            if nDrawn > 0 && tEl > 0.5
                fprintf('Playback: %d frames drawn in %.1f s = %.1f fps (requested %d fps)\n', ...
                    nDrawn, tEl, nDrawn/tEl, fps);
                fprintf('   per frame: map %.2f s | vis %.2f s | drawnow %.2f s\n', ...
                    app.playTimes(1)/nDrawn, app.playTimes(2)/nDrawn, tDraw/nDrawn);
            end
        end

        function finishPlayback(app, oldModes)
            if ~isvalid(app), return, end
            stopPlayback(app);
            try
                app.VisualizationPlot.XLimMode = oldModes{1};
                app.VisualizationPlot.YLimMode = oldModes{2};
                app.VisualizationPlot.ZLimMode = oldModes{3};
                app.MapPlot.XLimMode = oldModes{4};
                app.MapPlot.YLimMode = oldModes{5};
            catch
            end
        end

        % Value changed function: MapType
        function MapTypeValueChanged(app, ~)

            switch app.MapType.Value
                case 'None'
                    app.MapTime.Enable = 'off';
                    cla(app.MapPlot);
                    colorbar(app.MapPlot,'off');

                case 'wall shear stress'
                    app.VisOptionsApp.minMapEditField.Value = '0';
                    app.VisOptionsApp.maxMapEditField.Value = '4';
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'wss (Pa)';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 0;

                    app.MapROIanalysis.Enable = 'off';

                    if ~app.isWSScalculated
                        msgbox('WSS not yet calculated, push Calculate Map');
                        return;
                    end

                case 'peak velocity'
                    app.VisOptionsApp.minMapEditField.Value = '0';
                    app.VisOptionsApp.maxMapEditField.Value = num2str(round(app.VENC/10));
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'velocity (cm/s)';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 0;
                    app.VisOptionsApp.projectionDropDown.Value = 'max';

                    app.MapROIanalysis.Enable = 'on';

                case 'mean velocity'
                    app.VisOptionsApp.minMapEditField.Value = '0';
                    app.VisOptionsApp.maxMapEditField.Value = num2str(round(app.VENC/50));
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'velocity (cm/s)';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 0;
                    app.VisOptionsApp.projectionDropDown.Value = 'mean';

                    app.MapROIanalysis.Enable = 'on';

                case 'kinetic energy'
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'KE (mJ)';
                    app.VisOptionsApp.minMapEditField.Value = '0';
                    app.VisOptionsApp.maxMapEditField.Value = '10';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 0;

                    app.MapROIanalysis.Enable = 'on';

                case 'energy loss'
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'EL (mW)';
                    app.VisOptionsApp.minMapEditField.Value = '-0.1';
                    app.VisOptionsApp.maxMapEditField.Value = '3';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 1;

                    app.MapROIanalysis.Enable = 'on';

                case 'vorticity'
                    app.VisOptionsApp.MapEditFieldLabel.Text = 'vorticity (rad)';
                    app.VisOptionsApp.minMapEditField.Value = '0';
                    app.VisOptionsApp.maxMapEditField.Value = '300';
                    app.VisOptionsApp.mask_erosion_checkbox.Value = 1;

                    app.MapROIanalysis.Enable = 'on';

            end
            app.visParams.minMap = str2double(app.VisOptionsApp.minMapEditField.Value);
            app.visParams.maxMap = str2double(app.VisOptionsApp.maxMapEditField.Value);
            if ~contains(app.MapType.Value,'None')
                app.MapTime.Enable = 'on';
                viewMap(app);
            end
        end

        % Value changed function: MapTime
        function MapTimeValueChanged(app, ~)
            viewMap(app);
        end

        % Value changed function: SliceSpinner_2
        function SliceSpinner_2ValueChanged(app, ~)
            updateVisualization(app);
            viewMap(app);
        end

        function VisOptionsButtonPushed(app, ~)
            app.VisOptionsApp = VisOptionsDialog(app, round(app.VENC/10));
        end

        % Button pushed function: CalculateMap
        function CalculateMapPushed(app, ~)

            switch app.MapType.Value
                case 'wall shear stress'
                    % gather parameters for calculation
                    prompt = {'Frames (peak systole (0) or all frames (1)):','Use wall effects (0 or 1):',...
                        'Viscosity (Pa•s):'};
                    dlgtitle = 'WSS calculation parameters';
                    dims = [1 65];
                    definput = {'0','0','0.0032'};
                    answer = inputdlg(prompt,dlgtitle,dims,definput);

                    currSeg = app.getCurrentSeg(1);

                    peakSystole = str2double(answer{1})==0;
                    viscosity = str2double(answer{3});

                    [xcoor_grid,ycoor_grid,zcoor_grid] = meshgrid((1:size(currSeg,2))*app.pixdim(1),(1:size(currSeg,1))*app.pixdim(2), ...
                        (1:size(currSeg,3))*app.pixdim(3));

                    [Faces,Verts] = isosurface(xcoor_grid,ycoor_grid,zcoor_grid,-1.*currSeg,-0.5);
                    [Faces,Verts] = SmoothLaplacian(Faces,Verts,15); %laplacian smoothing for surface (Kevin Moerman)

                    % check and correct surface faces / vertices
                    [surface_faces,surface_vertices] = cleanupFV(Faces,Verts);
                    surface_vertices = surface_vertices .*1e-3;

                    % calculate normal vectors - uses external function
                    n = patchnormals(struct('faces',surface_faces,'vertices',surface_vertices));

                    mask_segmentation = find(currSeg);
                    maskedData_x = xcoor_grid(mask_segmentation) .*1e-3;
                    maskedData_y = ycoor_grid(mask_segmentation) .*1e-3;
                    maskedData_z = zcoor_grid(mask_segmentation) .*1e-3;

                    points_inside_mesh = isPointInsideMesh(surface_faces,surface_vertices,n,[maskedData_x,maskedData_y,maskedData_z],'inside');

                    % VARIABLE INWARD NORMAL:
                    number_of_points_on_normal = ones(size(surface_vertices,1),1).*3; %round(length_inward_normal_in_m./distance_per_point_in_m);
                    length_inward_normal_in_m  = getMaximumDiameter(surface_faces,surface_vertices,n) ./ 2;% ./ number_of_points_on_normal

                    diameter = length_inward_normal_in_m.*2*100;

                    L = (isnan(length_inward_normal_in_m));
                    workaround1 = length_inward_normal_in_m;
                    workaround1(L) = [];
                    length_inward_normal_in_m(L)=mean(workaround1);

                    disp(['mean length_inward_normal_in_cm = ' num2str(mean(length_inward_normal_in_m)*100)])
                    disp(['max length_inward_normal_in_cm = ' num2str(max(length_inward_normal_in_m)*100)])
                    disp(['min length_inward_normal_in_cm = ' num2str(min(length_inward_normal_in_m)*100)])

                    close all;
                    figure('Name','Diameter');
                    patch('faces',Faces,'vertices',Verts,'EdgeColor','none','FaceVertexCData',diameter,'FaceColor','interp','faceAlpha',1);colorbar
                    axis equal, view([0 0 1]); axis off
                    caxis([0 4])
                    axis ij
                    set(gca,'ZDir','reverse');
                    hold off
                    drawnow;

                    %% STEP 2: DATA INTERPOLATION
                    disp('================================================================================')
                    disp('Step 2: interpolating velocity data.');
                    maskedData_x = [maskedData_x(points_inside_mesh(:)); surface_vertices(:,1)];
                    maskedData_y = [maskedData_y(points_inside_mesh(:)); surface_vertices(:,2)];
                    maskedData_z = [maskedData_z(points_inside_mesh(:)); surface_vertices(:,3)];

                    if peakSystole
                        cardphases = app.time_peak;
                    else
                        cardphases = 1:app.nframes;
                        h = waitbar(0, sprintf('Calculating WSS...'));
                    end

                    idx_number_cardiac_phase = 1;
                    app.WSS_matrix = {};
                    app.F_matrix = {};
                    app.V_matrix = {};

                    for t = cardphases

                        velocity_x = double(currSeg.*app.v(:,:,:,1,t)).*1e-3;
                        velocity_y = double(currSeg.*app.v(:,:,:,2,t)).*1e-3;
                        velocity_z = double(currSeg.*app.v(:,:,:,3,t)).*1e-3;

                        velocity_x = velocity_x(mask_segmentation);
                        velocity_y = velocity_y(mask_segmentation);
                        velocity_z = velocity_z(mask_segmentation);

                        %%% VELOCITY DATA
                        velocity_x = [velocity_x(points_inside_mesh(:)); zeros(size(surface_vertices,1),1)];
                        velocity_y = [velocity_y(points_inside_mesh(:)); zeros(size(surface_vertices,1),1)];
                        velocity_z = [velocity_z(points_inside_mesh(:)); zeros(size(surface_vertices,1),1)];

                        % Do some checks
                        % check if input has same size all around
                        if ~isequaln(size(maskedData_x),size(maskedData_y),size(maskedData_z),size(velocity_x),size(velocity_y),size(velocity_z))
                            disp(size(maskedData_x),size(maskedData_y),size(maskedData_z),size(velocity_x),size(velocity_y),size(velocity_z))
                            error('Please make sure that position and velocity input all have the same size.')
                        end
                        if any(isnan(velocity_x(:))) ||  any(isnan(velocity_y(:))) || any(isnan(velocity_z(:)))
                            error('ML:ISNAN','Stop it, NaN in the data. Line 73, calculate_wss5.m')
                        end
                        if ~license('checkout','Curve_Fitting_Toolbox')
                            error('out of licenses');
                        end

                        [shearstress_object,surface_faces,surface_vertices] = calculate_wss_3d_flexdiameter(...
                            n,number_of_points_on_normal,length_inward_normal_in_m,maskedData_x,maskedData_y,maskedData_z,...
                            velocity_x,velocity_y,velocity_z,viscosity,surface_faces,surface_vertices);

                        WSS = shearstress_object.wallshearstress;
                        WSS(isnan(WSS))=0;

                        app.WSS_matrix{idx_number_cardiac_phase} = WSS;
                        app.F_matrix{idx_number_cardiac_phase} = surface_faces;
                        app.V_matrix{idx_number_cardiac_phase} = surface_vertices*1e+3; % convert back to mm
                        idx_number_cardiac_phase = idx_number_cardiac_phase + 1;
                        if exist('h')
                            waitbar (t/app.nframes, h)
                        end
                    end
                    if exist('h')
                        close(h);
                    end

                    viewMap(app);

                    app.isWSScalculated = 1;
            end
        end

        % -----------------------------------------------------------------
        % HELPER: image of the plot area(s) for the GIF export.
        % getframe() of a uifigure is a real screen capture and takes ~2 s per
        % frame, so the axes (with their colorbars) are copied into hidden
        % classic figures and rendered off-screen instead. If anything goes
        % wrong, the screen capture is used (with the region taken from the
        % axes positions, not from fixed pixel numbers).
        % -----------------------------------------------------------------
        function rect = mapPanelRect(app)
            % screen-capture rectangle [x y w h] (figure pixels) of the Map
            % panel, taken from the panel's actual position so it follows
            % any change of the panel size (same rect as the earlier fixed
            % [476 25 475 690], i.e. the panel minus its 12 px title strip)
            pg = getpixelposition(app.MapGroup, true);
            rect = [pg(1) pg(2) pg(3) pg(4)-12];
            figPos = getpixelposition(app.FlowProcessingUIFigure);
            rect(1) = max(rect(1), 1);
            rect(2) = max(rect(2), 1);
            rect(3) = min(rect(3), figPos(3) - rect(1) + 1);
            rect(4) = min(rect(4), figPos(4) - rect(2) + 1);
            rect = round(rect);
        end

        function ff = captureVisFrame(app, withMap)
            if app.captureFastOK
                try
                    im = app.renderAxesCopy('vis', app.VisualizationPlot, app.VisualizationGroup, app.cbar_vis);
                    if withMap
                        cbMap = findobj(app.MapGroup, 'Type', 'colorbar');
                        imM = app.renderAxesCopy('map', app.MapPlot, app.MapGroup, cbMap);
                        if size(imM,1) ~= size(im,1)
                            imM = imresize(imM, [size(im,1) size(imM,2)]);
                        end
                        im = [im, imM];
                    end
                    ff = struct('cdata', im, 'colormap', []);
                    return
                catch ME
                    app.captureFastOK = false;
                    fprintf('Fast GIF capture failed (%s) - using screen capture instead.\n', ME.message);
                end
            end
            pv = getpixelposition(app.VisualizationPlot, true);     % [x y w h] in the figure
            rect = pv;
            if withMap
                pm = getpixelposition(app.MapPlot, true);
                pg = getpixelposition(app.MapGroup, true);
                right = max(pm(1)+pm(3), pg(1)+pg(3));
                rect = [pv(1) pv(2) right-pv(1) pv(4)];
            end
            ff = getframe(app.FlowProcessingUIFigure, round(rect));
        end

        % render a copy of one UIAxes (+ its colorbar) in a hidden figure and
        % return the part of the image that is the axes area
        function im = renderAxesCopy(app, key, ax, panel, cb)
            pp   = getpixelposition(panel);           % container size [x y w h]
            apos = getpixelposition(ax);              % axes position inside the container
            hF = app.captureFigs.(key);
            if isempty(hF) || ~isvalid(hF)
                hF = figure('Visible','off', 'MenuBar','none', 'ToolBar','none', ...
                    'NumberTitle','off', 'HandleVisibility','off', 'Units','pixels', ...
                    'InvertHardcopy','off', 'PaperPositionMode','auto');
                app.captureFigs.(key) = hF;
            end
            set(hF, 'Position',[100 100 pp(3) pp(4)], 'Color',panel.BackgroundColor);
            delete(hF.Children);
            if isempty(cb) || ~all(isvalid(cb))
                cb = [];
            end
            copyobj([ax; cb(:)], hF);
            im = print(hF, '-RGBImage', '-r0', '-opengl');
            sc = size(im,1) / pp(4);                  % print resolution vs. screen pixels
            r1 = max(1, round((pp(4) - (apos(2)+apos(4))) * sc) + 1);
            r2 = min(size(im,1), round((pp(4) - apos(2)) * sc));
            c1 = max(1, round(apos(1) * sc));
            c2 = min(size(im,2), round((apos(1)-1+apos(3)) * sc));
            im = im(r1:r2, c1:c2, :);
        end

        function closeCaptureFigs(app)
            for key = {'vis','map'}
                hF = app.captureFigs.(key{1});
                if ~isempty(hF) && isvalid(hF), delete(hF); end
                app.captureFigs.(key{1}) = [];
            end
        end

        % Button pushed function: SaveAnimation
        function SaveAnimationButtonPushed(app, ~)

            stopPlayback(app);
            saveFrame = app.TimeframeSpinner.Value;
            % temporarily hide other things for plotting
            app.MapPlot.Toolbar.Visible = 'off';
            app.VisualizationPlot.Toolbar.Visible = 'off';
            app.TimeframeSpinner.Visible = 'off';
            app.TimeframeSpinnerLabel.Visible = 'off';
            app.VisOptionsDropDown.Visible = 'off';
            app.SliceSpinner_2.Visible = 'off';
            app.SliceSpinner_2Label.Visible = 'off';

            app.MapType.Visible = 'off';

            [file,path] = uiputfile([app.directory '\*.gif'],'Selection file name and location');
            filename = fullfile(path,file);

            % user selection of FPS
            prompt = {'output frame/s (1 to 30)):'};
            dlgtitle = 'Select frames per second';
            dims = [1 65];
            definput = {'5'};
            answer = inputdlg(prompt,dlgtitle,dims,definput);
            delay = 1/str2double(answer{1});
            app.captureFastOK = true;
            % loop over time frames and record
            tm = zeros(1,4);                         % timing: vis update | map | capture | encode+write
            nT = app.TimeframeSpinner.Limits(2);     % nframes, or all windows of multi-cycle pathlines
            for t = 1:nT
                tk = tic;
                app.TimeframeSpinner.Value = t;
                if t == 1
                    updateVisualization(app);        % full draw once (sets limits, camera)
                else
                    updateVisualizationData(app);    % afterwards only the frame data changes
                end

                % freeze limits to avoid jittering in gif
                if t == 1
                    veclim_x = app.VisualizationPlot.XLim;
                    veclim_y = app.VisualizationPlot.YLim;
                    veclim_z = app.VisualizationPlot.ZLim;
                    app.VisualizationPlot.XLimMode = 'manual';
                    app.VisualizationPlot.YLimMode = 'manual';
                    app.VisualizationPlot.ZLimMode = 'manual';
                    maplim_x = app.MapPlot.XLim;
                    maplim_y = app.MapPlot.YLim;
                else
                    app.VisualizationPlot.XLim = veclim_x;
                    app.VisualizationPlot.YLim = veclim_y;
                    app.VisualizationPlot.ZLim = veclim_z;
                    app.MapPlot.XLim = maplim_x;
                    app.MapPlot.YLim = maplim_y;
                end
                drawnow;
                tm(1) = tm(1) + toc(tk);

                tk = tic;
                withMap = ~contains(app.MapType.Value,'None');
                if withMap
                    app.TimeframeSpinner.Value = t;
                    viewMap(app);
                    drawnow;
                end
                tm(2) = tm(2) + toc(tk);

                tk = tic;
                ff = app.captureVisFrame(withMap);
                tm(3) = tm(3) + toc(tk);

                tk = tic;
                % Turn screenshot into image (all GIF frames must have the same size)
                im = frame2im(ff);
                if t == 1
                    size0 = size(im);
                elseif ~isequal(size(im), size0)
                    im = imresize(im, size0(1:2));
                end
                % add time label
                im = insertText(im,[100 1],sprintf('t = %2.2f s', (t-1)*(app.timeres/1000)/app.pathlineTimeFactor()),'BoxColor','white','FontSize',18);

                % Turn image into indexed image (the gif format needs this)
                % ('nodither': much faster than the default dithering)
                [imind,cm] = rgb2ind(im,256,'nodither');

                if t == 1
                    imwrite(imind,cm,filename,'gif', 'WriteMode','overwrite','DelayTime', delay, 'LoopCount', Inf);
                else
                    imwrite(imind,cm, filename,'gif','WriteMode','append','DelayTime',delay);
                end
                tm(4) = tm(4) + toc(tk);
            end
            fprintf(['Save animation, %d frames: vis update %.1f s | map %.1f s | ' ...
                'capture %.1f s | encode+write %.1f s\n'], nT, tm);
            closeCaptureFigs(app);

            % turn back on
            app.VisualizationPlot.XLimMode = 'auto';
            app.VisualizationPlot.YLimMode = 'auto';
            app.VisualizationPlot.ZLimMode = 'auto';
            app.TimeframeSpinner.Visible = 'on';
            app.TimeframeSpinnerLabel.Visible = 'on';
            app.VisOptionsDropDown.Visible = 'on';
            if strncmp(app.VisOptionsDropDown.Value,'slice-wise',10)
                app.SliceSpinner_2.Visible = 'on';
                app.SliceSpinner_2Label.Visible = 'on';
            end

            app.MapType.Visible = 'on';
            app.MapPlot.Toolbar.Visible = 'on';
            app.VisualizationPlot.Toolbar.Visible = 'on';
            app.TimeframeSpinner.Value = saveFrame;
        end

        % Button pushed function: SaveRotatedAnimation
        function SaveRotatedAnimationButtonPushed(app, ~)

            stopPlayback(app);
            saveFrame = app.TimeframeSpinner.Value;
            if strcmp(app.VisOptionsDropDown.Value,'slice-wise')
                errordlg('rotated animation not available for slice-wise vectors')
                return;
            elseif strcmp(app.VisOptionsDropDown.Value,'None')
                errordlg('rotated animation needs the visualization viewer: choose segmentation or centerline contours')
                return;
            end
            app.rotAngles2 = [0 0 0];
            disp('only native orientation allowed for animated rotations');

            % temporarily hide other things for plotting
            app.MapPlot.Toolbar.Visible = 'off';
            app.VisualizationPlot.Toolbar.Visible = 'off';
            app.TimeframeSpinner.Visible = 'off';
            app.TimeframeSpinnerLabel.Visible = 'off';
            app.VisOptionsDropDown.Visible = 'off';
            app.SliceSpinner_2.Visible = 'off';
            app.SliceSpinner_2Label.Visible = 'off';
            app.MapType.Visible = 'off';

            [file,path] = uiputfile([app.directory '\*.gif'],'Selection file name and location');
            filename = fullfile(path,file);

            % --- PRE-LOOP: render frame 1 at zero rotation to establish
            % stable limits BEFORE freezing them. axis tight is still active here.
            app.TimeframeSpinner.Value = 1;
            updateVisualization(app);
            drawnow;

            % Capture the stable limits from the neutral render
            veclim_x = app.VisualizationPlot.XLim;
            veclim_y = app.VisualizationPlot.YLim;
            veclim_z = app.VisualizationPlot.ZLim;
            maplim_x = app.MapPlot.XLim;
            maplim_y = app.MapPlot.YLim;

            % Freeze limits and suppress axis tight for the entire loop
            app.VisualizationPlot.XLim = veclim_x;
            app.VisualizationPlot.YLim = veclim_y;
            app.VisualizationPlot.ZLim = veclim_z;
            app.VisualizationPlot.XLimMode = 'manual';
            app.VisualizationPlot.YLimMode = 'manual';
            app.VisualizationPlot.ZLimMode = 'manual';
            app.MapPlot.XLim = maplim_x;
            app.MapPlot.YLim = maplim_y;

            % --- AUTOMATIC ZOOM: 'vis3d' freezes the view angle with enough margin to
            % fit the box in every orientation, which looks zoomed out. Instead let
            % MATLAB fit the (frozen) box at a number of orientations around the
            % rotation and use the widest of those angles: as tight as possible
            % without clipping at any point of the rotation.
            axR = app.VisualizationPlot;
            nSample  = 24;
            fitAngle = 0;
            for ii = 0:nSample-1
                view(axR, [0 0 1]);
                camorbit(axR, ii*360/nSample, 0, [1 1 0]);   % same orbit as in the loop below
                axR.CameraViewAngleMode = 'auto';
                drawnow;                                     % the auto angle is computed on redraw
                fitAngle = max(fitAngle, axR.CameraViewAngle);
            end
            axis(axR, 'vis3d');                      % lock aspect ratio for rotation
            view(axR, [0 0 1]);
            axR.CameraViewAngle = min(fitAngle*1.02, 175);   % 2% margin
            if app.mapZoom ~= 1
                camzoom(axR, app.mapZoom);           % keep the zoom set with the scroll wheel
            end

            app.isAnimating = true;  % suppresses axis tight inside update functions
            app.captureFastOK = true;

            ct_time = 1;
            ct_rotation = 0;
            for t = 1:180
                app.TimeframeSpinner.Value = ct_time;
                updateVisualizationData(app);   % fast path – data only, no axis reset

                % Apply current rotation
                view(app.VisualizationPlot, [0 0 1]);
                camorbit(app.VisualizationPlot, 4*ct_rotation, 0, [1 1 0]);

                % Re-apply frozen limits (vis3d may relax them slightly)
                app.VisualizationPlot.XLim = veclim_x;
                app.VisualizationPlot.YLim = veclim_y;
                app.VisualizationPlot.ZLim = veclim_z;
                app.MapPlot.XLim = maplim_x;
                app.MapPlot.YLim = maplim_y;

                drawnow;

                % Capture and write frame
                ff = app.captureVisFrame(false);
                im = frame2im(ff);
                if t == 1
                    size0 = size(im);
                elseif ~isequal(size(im), size0)
                    im = imresize(im, size0(1:2));
                end
                im = insertText(im, [100 1], sprintf('t = %2.2f s', (ct_time-1)*(app.timeres/1000)), ...
                    'BoxColor','white','FontSize',18);
                [imind,cm] = rgb2ind(im,256);
                delay = 1/(5*2);
                if t == 1
                    imwrite(imind,cm,filename,'gif', 'WriteMode','overwrite','DelayTime', delay, 'LoopCount', Inf);
                else
                    imwrite(imind,cm, filename,'gif','WriteMode','append','DelayTime',delay);
                end

                if mod(t,2) == 1
                    ct_rotation = ct_rotation + 1;
                else
                    ct_time = ct_time + 1;
                    if ct_time > app.nframes, ct_time = 1; end
                end
            end

            % Restore state
            closeCaptureFigs(app);
            app.isAnimating = false;
            app.VisualizationPlot.XLimMode = 'auto';
            app.VisualizationPlot.YLimMode = 'auto';
            app.VisualizationPlot.ZLimMode = 'auto';
            app.TimeframeSpinner.Visible = 'on';
            app.TimeframeSpinnerLabel.Visible = 'on';
            app.VisOptionsDropDown.Visible = 'on';
            if strncmp(app.VisOptionsDropDown.Value,'slice-wise',10)
                app.SliceSpinner_2.Visible = 'on';
                app.SliceSpinner_2Label.Visible = 'on';
            end
            app.MapType.Visible = 'on';
            app.MapPlot.Toolbar.Visible = 'on';
            app.VisualizationPlot.Toolbar.Visible = 'on';
            app.TimeframeSpinner.Value = saveFrame;
        end

        % Button pushed function: MapROIanalysis
        function MapROIanalysisPushed(app, ~)
            % turn off smoothing (it resizes outImg, breaking idx alignment)
            app.VisOptionsApp.smoothMap_checkbox.Value = 0;
            viewMap(app);
            clc; close(figure(700));
            choice = 2;
            while choice == 2
                close(figure(700));
                disp('Draw ROI in map image to check results')
                app.MapPlot.Toolbar.Visible = 'off';
                h = drawpolygon(app.MapPlot,'color', ...
                    visColor(app.VisOptionsApp.TextcolorDropDown_2.Value),'FaceAlpha',0);
                BW = createMask(h); idx = find(BW);
                ff = getframe(app.FlowProcessingUIFigure, app.mapPanelRect());
                im = frame2im(ff);
                app.MapPlot.Toolbar.Visible = 'on';
                saveFrame = app.TimeframeSpinner.Value;

                % Pre-compute map for all frames — avoids calling viewMap
                % (which re-renders everything) once per frame.
                map_var = app.computeMapROI(idx);

                card_time = (0:app.nframes-1) * app.timeres;
                [fig, paramString, saveString] = app.plotROIresult( ...
                    700, im, card_time, map_var, app.MapType.Value);

                app.TimeframeSpinner.Value = saveFrame;
                choice = choosedialog_2;

                if choice == 1
                    prompt = {'save name:'}; dims = [1 50];
                    answer = inputdlg(prompt,'set save name ROI analysis',dims,{'vessel'});
                    savePrefix = strcat(answer{1},'_',saveString);
                    saveFolder = fullfile(app.directory,'map_results');
                    mkdir(saveFolder);
                    saveName = fullfile(saveFolder,'mapROI_results');
                    tbl = array2table(cat(2,card_time', ...
                        mean(map_var,1,'omitnan')',max(map_var,[],1,'omitnan')'));
                    tbl.Properties.VariableNames = ...
                        ["cardiac time(ms)","ROI_average","ROI_max"];
                    writetable(tbl,[saveName '.xlsx'], ...
                        'Sheet',savePrefix,'WriteMode','overwritesheet');
                    imwrite(frame2im(getframe(fig)), ...
                        [saveName '_' savePrefix '.tiff']);

                    answer2 = questdlg( ...
                        'Re-use ROI for other params and save results?', ...
                        'Re-use Map ROI','Yes','No','Yes');
                    if strcmp(answer2,'Yes')
                        mapTypes = {'peak velocity','mean velocity', ...
                            'kinetic energy','energy loss','vorticity'};
                        % once WSS has been calculated the ROI can be applied to it too:
                        % it is projected through the volume onto the WSS surface
                        if app.isWSScalculated
                            mapTypes{end+1} = 'wall shear stress';
                        end
                        mapTypes(contains(mapTypes,app.MapType.Value)) = [];
                        origMapType = app.MapType.Value;
                        % Save user's current map scale to restore at the end
                        savedMinMap = app.visParams.minMap;
                        savedMaxMap = app.visParams.maxMap;
                        for mt = 1:length(mapTypes)
                            app.MapType.Value = mapTypes{mt};
                            % Apply the default scale for this map type
                            [defMin, defMax] = app.defaultMapScale(mapTypes{mt});
                            app.visParams.minMap = defMin;
                            app.visParams.maxMap = defMax;
                            app.VisOptionsApp.minMapEditField.Value = num2str(defMin);
                            app.VisOptionsApp.maxMapEditField.Value = num2str(defMax);
                            % Render the new map type so the screenshot reflects it
                            viewMap(app);
                            drawnow;
                            card_time2 = card_time;
                            if strcmp(mapTypes{mt},'wall shear stress')
                                [map_var2, selV, wFrames] = app.computeWSSROI(idx);
                                if isempty(map_var2)
                                    disp('ROI does not overlap the WSS surface: WSS skipped');
                                    continue
                                end
                                card_time2 = card_time(wFrames);
                                % mark the selected part of the surface in the screenshot
                                kV = 1; if numel(app.V_matrix) > 1, kV = app.cardiacFrame(); end
                                Vsel = app.V_matrix{kV}(selV,:);
                                hold(app.MapPlot,'on');
                                scatter3(app.MapPlot,Vsel(:,1),Vsel(:,2),Vsel(:,3),12,'k','filled','PickableParts','none');
                                hold(app.MapPlot,'off');
                                drawnow;
                            end
                            ff2 = getframe(app.FlowProcessingUIFigure, app.mapPanelRect());
                            im2 = frame2im(ff2);
                            if ~strcmp(mapTypes{mt},'wall shear stress')
                                map_var2 = app.computeMapROI(idx);
                            end
                            [fig2,~,ss2] = app.plotROIresult( ...
                                700,im2,card_time2,map_var2,mapTypes{mt});
                            sp2 = strcat(answer{1},'_',ss2);
                            tbl2 = array2table(cat(2,card_time2', ...
                                mean(map_var2,1,'omitnan')', ...
                                max(map_var2,[],1,'omitnan')'));
                            tbl2.Properties.VariableNames = ...
                                ["cardiac time(ms)","ROI_average","ROI_max"];
                            writetable(tbl2,[saveName '.xlsx'], ...
                                'Sheet',sp2,'WriteMode','overwritesheet');
                            imwrite(frame2im(getframe(fig2)), ...
                                [saveName '_' sp2 '.tiff']);
                        end
                        % Restore user's original scale
                        app.visParams.minMap = savedMinMap;
                        app.visParams.maxMap = savedMaxMap;
                        app.VisOptionsApp.minMapEditField.Value = num2str(savedMinMap);
                        app.VisOptionsApp.maxMapEditField.Value = num2str(savedMaxMap);
                        % go back to the map the user started from
                        app.MapType.Value = origMapType;
                        viewMap(app);
                    end
                    msgbox(['results saved to ' saveName '.xlsx'], ...
                        'Saving complete','replace');
                    break;
                elseif choice == 0
                    close(figure(700));
                    disp('ROI analysis cancelled')
                end
            end
        end

        % -----------------------------------------------------------------
        % HELPER: return the default [min, max] scale for each map type.
        % Matches the scaletmp values defined inside viewMap.
        % -----------------------------------------------------------------
        function [minVal, maxVal] = defaultMapScale(app, mapType)
            switch mapType
                case 'wall shear stress';  minVal = 0;      maxVal = 4;
                case 'peak velocity';      minVal = 0;      maxVal = round(app.VENC/10);
                case 'mean velocity';      minVal = 0;      maxVal = round(app.VENC/50);
                case 'kinetic energy';     minVal = 0;      maxVal = 20;
                case 'energy loss';        minVal = -0.001; maxVal = 4;
                case 'vorticity';          minVal = 0;      maxVal = 250;
                otherwise;                minVal = 0;      maxVal = 1;
            end
        end

        % -----------------------------------------------------------------
        % HELPER: pre-compute 2D projected map values at ROI pixels for
        % all timeframes without re-rendering the axis each iteration.
        % -----------------------------------------------------------------
        function map_var = computeMapROI(app, idx)
            nf = app.nframes;
            t0 = app.cardiacFrame();

            % Rotate velocity once (rotation fixed for all frames)
            [~, currV_rot1, ~] = app.rotateVol3D( ...
                app.segment, app.v(:,:,:,:,1)/10, ...
                app.MAG(:,:,:,1), app.rotAngles2);
            sz_full = size(currV_rot1, 1:3);

            % Rotate segmentation
            currSeg0 = app.getCurrentSeg(t0);
            tmp = imrotate3(double(currSeg0),app.rotAngles2(2),[0 -1 0],'nearest');
            tmp = imrotate3(tmp,             app.rotAngles2(1),[-1 0 0],'nearest');
            currSeg = logical(imrotate3(tmp, app.rotAngles2(3),[0  0 1],'nearest'));
            if ~isequal(sz_full, size(currSeg))
                pad = false(sz_full);
                r=min(sz_full(1),size(currSeg,1));
                c=min(sz_full(2),size(currSeg,2));
                s=min(sz_full(3),size(currSeg,3));
                pad(1:r,1:c,1:s)=currSeg(1:r,1:c,1:s);
                currSeg=pad;
            end
            if app.VisOptionsApp.mask_erosion_checkbox.Value
                currSeg = mask_erosion(currSeg,0);
            end

            % Build rotated velocity for all frames
            if contains(app.MapTime.Value,'resolved')
                currV = zeros([sz_full,3,nf],'like',app.v);
                for tt = 1:nf
                    [~,vtt,~] = app.rotateVol3D( ...
                        app.segment,app.v(:,:,:,:,tt)/10, ...
                        app.MAG(:,:,:,1),app.rotAngles2);
                    currV(:,:,:,:,tt) = vtt;
                end
            else
                currV = repmat(currV_rot1,[1 1 1 1 nf]);
            end
            vx = currSeg.*currV(:,:,:,1,:);
            vy = currSeg.*currV(:,:,:,2,:);
            vz = currSeg.*currV(:,:,:,3,:);

            % Compute 4D outVol for all frames at once
            switch app.MapType.Value
                case {'peak velocity','mean velocity'}
                    outVol = squeeze(currSeg.*sqrt(vx.^2+vy.^2+vz.^2));
                case 'kinetic energy'
                    rho=1.060; vv=prod(app.pixdim/1000)*1000;
                    vel=(vx/100).^2+(vy/100).^2+(vz/100).^2;
                    outVol=squeeze(1e6*0.5*rho*vv*currSeg.*vel);
                case 'energy loss'
                    v1=squeeze(vx);v2=squeeze(vy);v3=squeeze(vz);
                    [v11,v12,v13]=gradient(v1);
                    [v21,v22,v23]=gradient(v2);
                    [v31,v32,v33]=gradient(v3);
                    div=zeros(size(v1));
                    for tt=1:nf
                        div(:,:,:,tt)=divergence(v1(:,:,:,tt),v2(:,:,:,tt),v3(:,:,:,tt));
                    end
                    gV={v11,v12,v13;v21,v22,v23;v31,v32,v33};
                    th=0;
                    for ii=1:3; for jj=1:3
                            d=double(ii==jj);
                            th=th+(gV{ii,jj}+gV{jj,ii}-(2/3)*div.*d).^2;
                    end; end
                outVol=squeeze(currSeg.*0.004.*(th/2)*prod(app.pixdim)/1000);
                case 'vorticity'
                    px=app.pixdim./1000;
                    [X,Y,Z]=meshgrid((1:sz_full(2))*px(2), ...
                        (1:sz_full(1))*px(1), ...
                        (1:sz_full(3))*px(3));
                    vxs=squeeze(vx)/100; vys=squeeze(vy)/100; vzs=squeeze(vz)/100;
                    cx=zeros(size(vxs));cy=cx;cz=cx;
                    for tt=1:nf
                        [cx(:,:,:,tt),cy(:,:,:,tt),cz(:,:,:,tt)]=...
                            curl(X,Y,Z,vxs(:,:,:,tt),vys(:,:,:,tt),vzs(:,:,:,tt));
                    end
                    outVol=squeeze(currSeg.*sqrt(cx.^2+cy.^2+cz.^2));
                otherwise
                    outVol=zeros([sz_full,nf]);
            end
            outVol(repmat(~currSeg,[1 1 1 nf]))=NaN;

            % Project and extract ROI values
            isSW = contains(app.VisOptionsDropDown.Value,'slice-wise');
            map_var = zeros(length(idx),nf);
            for t = 1:nf
                vol_t = outVol(:,:,:,t);
                if isSW
                    img_t = vol_t(:,:,app.SliceSpinner_2.Value);
                elseif contains(app.VisOptionsApp.projectionDropDown.Value,'mean') || contains(app.MapType.Value, 'mean velocity')
                    img_t = mean(vol_t,3,'omitnan');
                else
                    img_t = max(vol_t,[],3,'omitnan');
                end
                map_var(:,t) = img_t(idx);
            end
        end

        % -----------------------------------------------------------------
        % HELPER: apply a 2D map ROI (pixel indices idx in the rotated 2D map
        % image) to the WSS surface. The ROI is projected through the volume
        % along the map's projection direction: every WSS surface vertex whose
        % voxel lies in a segmented column under the ROI is selected (both
        % walls). Returns the WSS magnitude of those vertices per frame
        % (nVertices x nFrames), the vertex mask, and the frame numbers.
        % -----------------------------------------------------------------
        function [map_var, selVerts, frames] = computeWSSROI(app, idx)
            map_var = []; selVerts = [];
            nW = numel(app.WSS_matrix);
            if nW > 1, frames = 1:nW; else, frames = min(app.time_peak, app.nframes); end

            % same rotation chain as the 2D map (see computeMapROI / rotateVol3D)
            ang = app.rotAngles2;
            rot = @(A) imrotate3(imrotate3(imrotate3(A, ang(2), [0 -1 0], 'nearest'), ...
                ang(1), [-1 0 0], 'nearest'), ang(3), [0 0 1], 'nearest');
            szFull = size(rot(double(app.segment)));       % size of the volume the map image is defined on

            % rotate a voxel-index volume along with the segmentation, so every rotated
            % voxel knows which original voxel it came from
            currSeg0 = app.getCurrentSeg(1);               % the WSS mesh was built from frame 1
            L    = reshape(1:numel(currSeg0), size(currSeg0));
            Lr   = rot(L);
            segR = rot(double(currSeg0)) > 0.5;
            sz = size(Lr);
            r = min(szFull(1),sz(1)); c = min(szFull(2),sz(2)); s = min(szFull(3),sz(3));
            Lp = zeros(szFull);  Lp(1:r,1:c,1:s) = Lr(1:r,1:c,1:s);
            Sp = false(szFull);  Sp(1:r,1:c,1:s) = segR(1:r,1:c,1:s);

            % segmented voxels in the columns under the ROI, mapped back to original voxels
            roi2d = false(szFull(1:2));
            roi2d(idx) = true;
            src = Lp(Sp & repmat(roi2d,[1 1 szFull(3)]));
            src = src(src > 0);
            if isempty(src), return, end
            Smask = false(size(currSeg0));
            Smask(src) = true;

            % WSS vertices are in mm on the (col,row,slice)*pixdim grid; pick the vertices
            % that touch a voxel of the projected region
            V  = app.V_matrix{1};
            rr = V(:,2)/app.pixdim(2);
            cc = V(:,1)/app.pixdim(1);
            ss = V(:,3)/app.pixdim(3);
            sm = size(Smask);
            selVerts = false(size(V,1),1);
            for dr = 0:1
                for dc = 0:1
                    for ds = 0:1
                        ri = min(max(floor(rr)+dr,1),sm(1));
                        ci = min(max(floor(cc)+dc,1),sm(2));
                        si = min(max(floor(ss)+ds,1),sm(3));
                        selVerts = selVerts | Smask(sub2ind(sm,ri,ci,si));
                    end
                end
            end
            if ~any(selVerts), return, end

            map_var = zeros(nnz(selVerts), nW);
            for k = 1:nW
                Wk = app.WSS_matrix{k};
                map_var(:,k) = sqrt(sum(Wk(selVerts,:).^2,2));
            end
        end

        % -----------------------------------------------------------------
        % HELPER: plot ROI waveform result, return figure + label strings
        % -----------------------------------------------------------------
        function [fig, paramString, saveString] = plotROIresult( ...
                ~, figNum, im, card_time, map_var, mapType)
            switch mapType
                case 'peak velocity';   paramString='peak velocity (cm/s)'; saveString='peak_velocity';
                case 'mean velocity';   paramString='mean velocity (cm/s)'; saveString='mean_velocity';
                case 'kinetic energy';  paramString='Max KE (\muJ)';        saveString='KE';
                case 'energy loss';     paramString='EL (mW)';              saveString='EL';
                case 'vorticity';       paramString='vorticity (rad)';      saveString='vorticity';
                case 'wall shear stress'; paramString='WSS (Pa)';           saveString='WSS';
                otherwise;              paramString=mapType;                 saveString=mapType;
            end
            fig=figure(figNum); clf;
            set(fig,'Name','ROI analysis','position',[2 42 958 684],'color','w');
            subplot(121); image(im); axis off;
            subplot(122);
            plot(card_time,mean(map_var,1,'omitnan'),'*-k','linewidth',2); hold on;
            plot(card_time,max(map_var,[],1,'omitnan'),'square-b','linewidth',2);
            xlabel('cardiac time (ms)'); ylabel(paramString);
            legend('ROI average','ROI max');
            box off; set(gca,'fontsize',16); hold off; drawnow;
        end


        % Button pushed function: MapVolumetricanalysis
        function MapVolumetricanalysisPushed(app,~)
            clc; close(figure(701));
            close(figure(701));
            app.MapPlot.Toolbar.Visible = 'off';

            isPeakWSS = 0;
            if contains(app.MapType.Value,'wall shear stress') && length(app.WSS_matrix) == 1 % only peak time frame calculated
                isPeakWSS = 1;
            end

            t = app.cardiacFrame();
            % first save image with current ROI and time frame
            ff = getframe(app.FlowProcessingUIFigure, app.mapPanelRect());
            % Turn screenshot into image
            im = frame2im(ff);
            app.MapPlot.Toolbar.Visible = 'on';
            % save state
            saveFrame = t;

            % loop through all frames using the 3D volume as the ROI, report summary statistics
            if contains(app.MapTime.Value,'resolved')
                if isPeakWSS
                    [~, outVol, idx_currSeg] = viewMap(app);
                    map_var = outVol;
                else
                    [~, outVol, idx_currSeg] = viewMap(app);
                    % outVol already contains all time frames, so
                    % simply grab the values now
                    tmp = reshape(outVol,[prod(size(outVol,1:3)) app.nframes]);
                    map_var = tmp(idx_currSeg,:); clear tmp;
                end
            else    % outVol has all time frames
                [~, outVol, idx_currSeg] = viewMap(app);
                map_var = zeros(length(idx_currSeg),app.nframes); % now we know the length of idx_currSeg to do preallocation
                for t = 1:app.nframes
                    tmp = reshape(outVol,prod(size(outVol,1:3)),app.nframes);
                    map_var(:,t) = tmp(idx_currSeg,t);
                end
            end
            map_var_integral = sum(mean(map_var,1))*app.timeres/1000; % 1 number. app.timeres/1000 is temporal resolution in seconds
            map_var_peak = max(mean(map_var,1)); % 1 number. peak vorticity along cardiac dimension

            switch app.MapType.Value
                case 'wall shear stress'
                    paramString = 'wall shear stress (Pa)';
                    saveString = 'wss';
                case 'peak velocity'
                    paramString = 'peak velocity (cm/s)';
                    saveString = 'peak_velocity';
                case 'mean velocity'
                    paramString = 'mean velocity (cm/s)';
                    saveString = 'mean_velocity';
                case 'kinetic energy'
                    paramString = 'Max KE (\muJ)';
                    saveString = 'KE';
                case 'energy loss'
                    paramString = 'EL (mW)';
                    saveString = 'EL';
                case 'vorticity'
                    paramString = 'vorticity (rad)';
                    saveString = 'vorticity';
            end

            % make image
            card_time = (0:app.nframes-1)*app.timeres;
            fig = figure(701); clf;
            set(fig,'Name','Volumetric analysis')
            set(fig,'position',[2    42   958   684])
            subplot(121);
            image(im); axis off equal;
            if ~isPeakWSS
                subplot(122);
                plot(card_time,mean(map_var,1),'*-k','linewidth',2)
                hold on;
                plot(card_time,max(map_var,[],1),'square-b','linewidth',2)
                xlabel('cardiac time (ms)'); ylabel(paramString); box off;
                set(gca,'fontsize',16)
                legend('Volume average', 'Volume max')
                hold off;
            end
            set(fig,'color', 'w')
            drawnow;

            app.TimeframeSpinner.Value = saveFrame;

            savePrefix = strcat('volumetric_',saveString);
            saveFolder = fullfile(app.directory,'map_results'); mkdir(saveFolder);
            saveName =  fullfile(saveFolder,'mapVol_results');

            % save variable
            if isPeakWSS
                tbl = array2table(cat(2,mean(map_var,1),max(map_var,[],1)));
                tbl.Properties.VariableNames = ["Vol_average","Vol_max"];
                writetable(tbl,[saveName '.xlsx'],'Sheet','volumetric_WSS_peakSystole','WriteMode','overwritesheet');
            else
                tbl = array2table(cat(2,card_time',mean(map_var,1)',max(map_var,[],1)',sum(map_var,1)'*app.timeres/1000));
                tbl.Properties.VariableNames = ["cardiac time(ms)","Vol_average","Vol_max","Vol_AUC"];
                writetable(tbl,[saveName '.xlsx'],'Sheet',saveString,'WriteMode','overwritesheet');
                tbl = array2table(cat(2,map_var_integral,map_var_peak));
                tbl.Properties.VariableNames = ["integral over time", "peak over time"];
                writetable(tbl,[saveName '.xlsx'],'Sheet',savePrefix,'WriteMode','inplace','Range','D1');
            end

            % grab and save image
            imgData = frame2im(getframe(fig));
            imwrite(imgData, [saveName '_' savePrefix '.tiff']);

            % inform of the saving
            msgbox(['results saved to ' saveName '.xlsx'], 'Saving complete','replace')

            app.TimeframeSpinner.Value = saveFrame;
            viewMap(app);
        end

        % Button pushed function: Axial
        function AxialButtonPushed(app, ~)
            switch app.ori.label
                case 'axial'
                    % this was an axial scan, reset rotation
                    app.rotAngles2 = [0 0 0];
                case 'sagittal'
                    app.rotAngles2 = [90 0 0];
                case 'coronal'
                    app.rotAngles2 = [90 0 0];
            end
            updateVisualization(app);
            viewMap(app);
        end

        % Button pushed function: Sagittal
        function SagittalButtonPushed(app, ~)
            switch app.ori.label
                case 'axial'
                    app.rotAngles2 = [0 90 0];
                case 'sagittal'
                    % this was an sagital scan, reset rotation
                    app.rotAngles2 = [0 0 0];
                case 'coronal'
                    app.rotAngles2 = [0 90 0];
            end
            updateVisualization(app);
            viewMap(app);
        end

        % Button pushed function: Coronal
        function CoronalButtonPushed(app, ~)
            switch app.ori.label
                case 'axial'
                    app.rotAngles2 = [90 0 0];
                case 'sagittal'
                    app.rotAngles2 = [0 90 0];
                case 'coronal'
                    % this was an coronal scan, reset rotation
                    app.rotAngles2 = [0 0 0];
            end
            updateVisualization(app);
            viewMap(app);
        end

        % Button pushed function: ResetRotation_2
        function ResetRotation_2ButtonPushed(app, ~)
            % update rotate angles (and reset zoom)
            app.mapZoom = 1;
            app.mapPan = struct('vis',[0 0],'map',[0 0]);
            app.removeCamPan(app.VisualizationPlot);
            app.removeCamPan(app.MapPlot);
            app.VisualizationPlot.CameraViewAngleMode = 'auto';
            app.MapPlot.CameraViewAngleMode = 'auto';
            app.rotAngles2 = [0 0 0];
            updateVisualization(app);
            viewMap(app);
        end

        % Button pushed function: VelocityUnwrapping
        function VelocityUnwrappingButtonPushed(app, ~)
            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            end

            app.TabGroup.SelectedTab = app.VelocityUnwrappingTab;
            app.TimeframeSpinner_3.Limits = [1,app.nframes];
            app.SliceSpinner.Limits = [1 size(app.angio,3)];

            % if we've already looked at maps and changed the time-frame,
            % then use that, otherwise calculate time_peak
            if app.TimeframeSpinner.Enable == 'off'
                if app.isSegmentationLoaded
                    if app.isTimeResolvedSeg
                        Vmag = app.aorta_seg.*squeeze(sqrt(sum(app.v.^2,4)));
                        idx = find(mean(app.aorta_seg,4));
                    else
                        currSeg = app.getCurrentSeg(1); % frame-independent static seg
                        Vmag = repmat(currSeg,[1 1 1 app.nframes]).*squeeze(sqrt(sum(app.v.^2,4)));
                        idx = find(sum(currSeg,4));
                    end
                    for t = 1:app.nframes
                        tmp = Vmag(:,:,:,t);
                        mean_velo(t) = mean(tmp(idx));
                    end
                    [~,app.time_peak] = find(mean_velo==max(mean_velo));
                end
                app.PeaksystoleEditField.Value = num2str(app.time_peak);
                app.TimeframeSpinner_3.Value = app.time_peak;
            else
                app.TimeframeSpinner_3.Value = app.cardiacFrame();
            end

            % if we have been on this page before and already have a slice,
            app.SliceSpinner.Value = round(size(app.angio,3)/2);

            plotVelocities(app);
        end

        % Button pushed function: DFWButtonPushed
        function DFWButtonPushed(app, ~)
            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            end

            h = waitbar(0, sprintf('Performing divergence free correction...'));
            for t = 1:app.nframes
                % original noisy data
                vxN = double(app.v(:,:,:,1,t));
                vyN = double(app.v(:,:,:,2,t));
                vzN = double(app.v(:,:,:,3,t));

                if app.isSegmentationLoaded
                    currSeg = app.getCurrentSeg(t);
                else
                    currSeg = app.segment;
                end
                currSeg = double(currSeg);

                vxN = vxN.*currSeg;
                vyN = vyN.*currSeg;
                vzN = vzN.*currSeg;

                % DivFree Wavelet with SureShrink, MAD and random cycle spinning
                % To remove the blocking artifacts, we do partial cycle spinning
                % Here we do 2^3=8 random shifts
                spins = 2;              % Number of cycle spinning per dimension
                isRandShift = 1;        % Use random shift
                minSize = 8*ones(1,3);  % Smallest wavelet level size
                %             minSize = 5*ones(1,3); % Smallest wavelet level size, fetal

                % Denoise
                [vxDFWsms,vyDFWsms,vzDFWsms] = dfwavelet_thresh_SURE_MAD_spin(vxN,vyN,vzN,minSize,app.pixdim,spins,isRandShift);

                app.v(:,:,:,1,t) = single(vxDFWsms);
                app.v(:,:,:,2,t) = single(vyDFWsms);
                app.v(:,:,:,3,t) = single(vzDFWsms);

                if exist('h')
                    waitbar (t/app.nframes, h)
                end
            end
            if exist('h')
                close(h);
            end
            app.DFW.Enable = 'off';
        end

        % Value changed function: SliceSpinner
        function SliceSpinnerValueChanged(app, ~)
            plotVelocities(app);
        end

        % Value changed function: TimeframeSpinner_3
        function TimeframeSpinner_3ValueChanged(app, ~)
            plotVelocities(app);
        end

        % Button pushed function: LaplaceUnwrap
        function LaplaceUnwrapButtonPushed(app, ~)
            disp('Performing 4D velocity unwrapping...')

            % if raw data is not yet cropped, do it now!
            if ~app.isRawDataCropped
                app = cropRawData(app);
                app.isRawDataCropped = 1;

                % disable crop buttons
                app.CropButton.Enable = 'off';
                app.AutoCropButton.Visible = 'off';
                app.CropButton_2.Enable = 'off';
                app.CropButton_3.Enable = 'off';
                app.FramesToUse.Enable = 'off';
            end

            % first remove outliers (force everything to +/- VENC)
            V2 = app.v;
            V2(V2 < -app.VENC) = -app.VENC;
            V2(V2 > app.VENC) = app.VENC;
            % now scale V2 to +/- pi for unwrapping
            V2 = V2./app.VENC.*pi;

            % grab velocities
            phi_w_x = squeeze(V2(:,:,:,1,:));
            phi_w_y = squeeze(V2(:,:,:,2,:));
            phi_w_z = squeeze(V2(:,:,:,3,:));

            % perform unwrapping
            if (size(phi_w_x,4))==1
                phi_w_x_unwrapped = phi_w_x + 2*pi .* double(unwrap_3D(phi_w_x));
                phi_w_y_unwrapped = phi_w_y + 2*pi .* double(unwrap_3D(phi_w_y));
                phi_w_z_unwrapped = phi_w_z + 2*pi .* double(unwrap_3D(phi_w_z));
            else
                phi_w_x_unwrapped = phi_w_x + 2*pi .* double(unwrap_4D(phi_w_x));
                phi_w_y_unwrapped = phi_w_y + 2*pi .* double(unwrap_4D(phi_w_y));
                phi_w_z_unwrapped = phi_w_z + 2*pi .* double(unwrap_4D(phi_w_z));
            end

            % find the absolute maximum phi value across unwrapped data
            max_phi = max(abs(phi_w_x_unwrapped(:)));
            if max(abs(phi_w_y_unwrapped(:))) > max_phi
                max_phi = max(abs(phi_w_y_unwrapped(:)));
            end
            if max(abs(phi_w_z_unwrapped(:))) > max_phi
                max_phi = max(abs(phi_w_z_unwrapped(:)));
            end

            % rescale images based on 'new' venc
            app.v(:,:,:,1,:) = phi_w_x_unwrapped./pi*app.VENC;
            app.v(:,:,:,2,:) = phi_w_y_unwrapped./pi*app.VENC;
            app.v(:,:,:,3,:) = phi_w_z_unwrapped./pi*app.VENC;
            app.vMean = mean(app.v,5);

            % we only do unwrapping once, so disable after completion
            app.LaplaceUnwrap.Enable = 'off';

            plotVelocities(app);
        end

        % Button pushed function: Unwrap_automatic
        function Unwrap_automaticButtonPushed(app, ~)
            sl = app.SliceSpinner.Value;
            tf = app.TimeframeSpinner_3.Value;

            currSeg = app.getCurrentSeg(t);
            tmpV = app.v(:,:,:,:,tf-1:tf).*repmat(currSeg, [1 1 1 3 2]);
            tmpV = squeeze(tmpV(:,:,sl,:,:));
            venc = app.VENC;
            vOut = unaliasSlice(tmpV,venc);

            % assign values back to app.v
            app.v(:,:,sl,:,tf) = permute(vOut,[1 2 4 3 5]);

            plotVelocities(app);
        end

        % Window button down function: FlowProcessingUIFigure
        function FlowProcessingUIFigureWindowButtonDown(app, event)
            % pan (middle button / shift + left) on the 3D views, then drag-rotate
            if strcmp(app.FlowProcessingUIFigure.SelectionType, 'extend') && app.panPress()
                return
            end
            % drag-rotate on the 3D views (Loading tab / Maps tab)
            if app.camAxesPress(event.Source.CurrentObject)
                return
            end
            if (app.TabGroup.SelectedTab == app.VelocityUnwrappingTab) && ...
                    ~isempty(event.Source.CurrentObject) && isequal(event.Source.CurrentObject.Type,'image') && ...
                    (app.Unwrap_manual_1.Value || app.Unwrap_manual_2.Value || app.Unwrap_manual_3.Value)

                imSize = size(app.angio,[1 2]);

                x1 = round(app.Unwrap_1.CurrentPoint);
                x2 = round(app.Unwrap_2.CurrentPoint);
                x3 = round(app.Unwrap_3.CurrentPoint);
                if x1(3) > 0 && x1(3) < imSize(1) && x1(1) > 0 && x1(1) < imSize(2) && app.Unwrap_manual_1.Value
                    currV = 1;
                    x = x1(3); y = x1(1);
                elseif  x2(3) > 0 && x2(3) < imSize(1) && x2(1) > 0 && x2(1) < imSize(2) && app.Unwrap_manual_2.Value
                    currV = 2;
                    x = x2(3); y = x2(1);
                elseif x3(3) > 0 && x3(3) < imSize(1) && x3(1) > 0 && x3(1) < imSize(2) && app.Unwrap_manual_3.Value
                    currV = 3;
                    x = x3(3); y = x3(1);
                end

                % perform unwrap
                venc = app.VENC;
                if app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) < 0
                    app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) = app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) + 2*venc;
                elseif app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) > 0
                    app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) = app.v(x,y,app.SliceSpinner.Value,currV,app.TimeframeSpinner_3.Value) - 2*venc;
                end
                plotVelocities(app);

            end
        end

        % Value changed function: flipvx
        function flipvxValueChanged(app, ~)
            app.mapCache = [];
            app.v(:,:,:,1,:) = -app.v(:,:,:,1,:);
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateVisualization(app);
        end

        % Value changed function: flipvy
        function flipvyValueChanged(app, ~)
            app.mapCache = [];
            app.v(:,:,:,2,:) = -app.v(:,:,:,2,:);
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateVisualization(app);
        end

        % Value changed function: flipvz
        function flipvzValueChanged(app, ~)
            app.mapCache = [];
            app.v(:,:,:,3,:) = -app.v(:,:,:,3,:);
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            updateVisualization(app);
        end

        % Key press function: FlowProcessingUIFigure
        function FlowProcessingUIFigureKeyPress(app, event)
            key = event.Key;
            % check the tab we're in first
            switch app.TabGroup.SelectedTab.Title
                case 'Velocity Unwrapping'
                    switch key
                        case 'rightarrow'
                            value = app.TimeframeSpinner_3.Value + 1;
                            if value > app.TimeframeSpinner_3.Limits(2)
                                value = 1;
                            end
                            app.TimeframeSpinner_3.Value = value;
                        case 'leftarrow'
                            value = app.TimeframeSpinner_3.Value - 1;
                            if value < 1
                                value = app.TimeframeSpinner_3.Limits(2);
                            end
                            app.TimeframeSpinner_3.Value = value;
                        case 'uparrow'
                            value = app.SliceSpinner.Value + 1;
                            if value > app.SliceSpinner.Limits(2)
                                value = 1;
                            end
                            app.SliceSpinner.Value = value;
                        case 'downarrow'
                            value= app.SliceSpinner.Value - 1;
                            if value < 1
                                value = app.SliceSpinner.Limits(2);
                            end
                            app.SliceSpinner.Value = value;
                    end
                    plotVelocities(app);

                case 'Maps'
                    switch key
                        case 'r'
                            ResetRotation_2ButtonPushed(app);
                        case 'space'
                            if strcmp(app.PlayButton.Enable,'on')
                                togglePlayback(app);
                            end
                        case 'rightarrow'
                            value = app.TimeframeSpinner.Value + 1;
                            if value > app.TimeframeSpinner.Limits(2)
                                value = 1;
                            end
                            app.TimeframeSpinner.Value = value;
                            TimeframeSpinnerValueChanged(app);
                        case 'leftarrow'
                            value = app.TimeframeSpinner.Value - 1;
                            if value < 1
                                value = app.TimeframeSpinner.Limits(2);
                            end
                            app.TimeframeSpinner.Value = value;
                            TimeframeSpinnerValueChanged(app);
                    end
                    if strncmp(app.VisOptionsDropDown.Value,'slice-wise',10)
                        switch key
                            case 'uparrow'
                                value = app.SliceSpinner_2.Value + 1;
                                if value > app.SliceSpinner_2.Limits(2)
                                    value = 1;
                                end
                                app.SliceSpinner_2.Value = value;
                                SliceSpinner_2ValueChanged(app);
                            case 'downarrow'
                                value= app.SliceSpinner_2.Value - 1;
                                if value < 1
                                    value = app.SliceSpinner_2.Limits(2);
                                end
                                app.SliceSpinner_2.Value = value;
                                SliceSpinner_2ValueChanged(app);
                        end
                    end

                case 'Loading and Preprocessing'
                    switch key
                        case 'r'
                            ResetRotationButtonPushed(app);
                    end

                case 'Flow and Pulse Wave Velocity'
                    switch key
                        case 'r'
                            ResetFlowRotationButtonPushed(app);
                    end
            end
        end

        % Button pushed function: AutoCropButton
        function AutoCropButtonPushed(app, ~)
            % Crop all data (as 'Finished Cropping' does) to the bounding box of
            % the segmentation plus a border of 1 voxel.
            if app.isRawDataCropped, return, end

            % segmentation to crop around: the loaded one (any mask / time frame),
            % or the (manually updated) automatic one
            if app.isSegmentationLoaded
                seg = any(app.aorta_seg ~= 0, 4);
            else
                seg = app.segment ~= 0;
            end
            idx = find(seg);
            if isempty(idx)
                uialert(app.FlowProcessingUIFigure, 'The segmentation is empty, there is nothing to crop around.', 'Auto-crop');
                return
            end
            sz = size(seg); sz(end+1:3) = 1;
            [ix, iy, iz] = ind2sub(sz, idx);
            lo = max([min(ix) min(iy) min(iz)] - 1, 1);
            hi = min([max(ix) max(iy) max(iz)] + 1, sz(1:3));

            % box mask (within any crop that was already drawn)
            box = zeros(size(app.mask));
            box(lo(1):hi(1), lo(2):hi(2), lo(3):hi(3)) = 1;
            app.mask = app.mask .* box;

            % crop info
            [mx, my, mz] = ind2sub(size(app.mask), find(app.mask));
            app.CropInfoTable.Data{1,1} = [num2str(min(mx)) ' to ' num2str(max(mx))];
            app.CropInfoTable.Data{2,1} = [num2str(min(my)) ' to ' num2str(max(my))];
            app.CropInfoTable.Data{3,1} = [num2str(min(mz)) ' to ' num2str(max(mz))];

            % crop the data, then disable all other crop options
            app = cropRawData(app);
            app.isRawDataCropped = 1;
            app.CropButton.Enable = 'off';
            app.AutoCropButton.Visible = 'off';
            app.CropButton_2.Enable = 'off';
            app.CropButton_3.Enable = 'off';
            app.FinishedCroppingButton.Enable = 'off';
            app.FramesToUse.Enable = 'off';

            View3DSegmentation(app);
            updateMIPs(app);
        end

        % Value changed function: VisOptionsDropDown
        function VisTypeDropDownValueChanged(app, ~)
            value = app.VisTypeDropDown.Value;
            if ~strcmp(value,'Pathlines')
                app.setTimeframeMax(app.nframes);   % multi-cycle pathlines may have extended it
            end
            switch value
                case 'Vectors'
                    app.VisOptionsApp.cutoffvaluesLabel.Text = 'vector scale';
                    app.VisOptionsApp.toXEditFieldLabel.Position = [73 180+162+22 25 22];
                    app.VisOptionsApp.toXEditFieldLabel.Text = 'to';
                    app.VisOptionsApp.maxQuiverEditField.Enable = 'on';
                    app.VisOptionsApp.maxQuiverEditField.Visible = 'on';
                case 'Streamlines'
                    app.VisOptionsApp.cutoffvaluesLabel.Text = 'min velocity';
                    app.VisOptionsApp.toXEditFieldLabel.Position = [73 180+162+22 40 22];
                    app.VisOptionsApp.toXEditFieldLabel.Text = 'cm/s';
                    app.VisOptionsApp.maxQuiverEditField.Enable = 'off';
                    app.VisOptionsApp.maxQuiverEditField.Visible = 'off';
                case 'Pathlines'
                    app.VisOptionsApp.cutoffvaluesLabel.Text = 'min velocity';
                    app.VisOptionsApp.toXEditFieldLabel.Position = [73 180+162+22 40 22];
                    app.VisOptionsApp.toXEditFieldLabel.Text = 'cm/s';
                    app.VisOptionsApp.maxQuiverEditField.Enable = 'off';
                    app.VisOptionsApp.maxQuiverEditField.Visible = 'off';
                    % Clean up streamline surfaces when switching to pathlines
                    if ~isempty(app.streamPatch)
                        try; delete(app.streamPatch); catch; end
                        app.streamPatch = [];
                    end
            end
            updateVisualization(app);
            viewMap(app);
        end

        % Value changed function: VisOptionsDropDown
        function VisOptionsDropDownValueChanged(app, ~)
            value = app.VisOptionsDropDown.Value;
            if strcmp(value,'None')
                % turn the visualization viewer off entirely (hidden, and not updated)
                app.VisualizationGroup.Visible = 'off';
                app.VisTypeDropDown.Visible = 'off';
                app.SliceSpinner_2Label.Visible = 'off';
                app.SliceSpinner_2.Visible = 'off';
                return
            end
            app.VisualizationGroup.Visible = 'on';
            app.VisTypeDropDown.Visible = 'on';
            switch value
                case 'slice-wise'
                    % add the magnitude slice, and re-plot the velocity vectors
                    % only in that slice
                    app.SliceSpinner_2Label.Visible = 'on';
                    app.SliceSpinner_2Label.Enable = 'on';
                    app.SliceSpinner_2.Visible = 'on';
                    app.SliceSpinner_2.Enable = 'on';
                    app.SliceSpinner_2.Value = round(size(app.angio,3)/2);
                    app.SliceSpinner_2.Limits = [1 size(app.angio,3)];

                    app.MapVolumetricanalysis.Enable = 'off';

                    app.VisOptionsApp.projectionDropDown.Enable = 'off';
                    app.VisOptionsApp.projectionDropDown_Label.Enable = 'off';
                    app.VisOptionsApp.VisPts_Label.Visible = 'off';
                    app.VisOptionsApp.VisPts_Label.Enable = 'off';
                    app.VisOptionsApp.VisPts.Visible = 'off';
                    app.VisOptionsApp.VisPts.Enable = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Visible = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Enable = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Value = 0;
                    showContoursIfEnabled(app, []);
                    app.VisOptionsApp.PathlineLengthLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineLengthLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineLengthEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineLengthEditField.Enable = 'off';
                    app.VisOptionsApp.PathlineReleaseLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineReleaseLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineReleaseEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineReleaseEditField.Enable = 'off';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Enable = 'off';
                    % the 3D surface would hide the slice: only 'none' / segmentation surface
                    app.VisOptionsApp.surfaceDropDown.Items = {'none','segmentation surface'};
                    app.VisOptionsApp.surfaceDropDown.Value = 'none';
                    app.VisTypeDropDown.Value = 'Vectors';
                case 'segmentation'
                    if ~isempty(app.sliceImg)
                        delete(findall(app.VisualizationPlot,'Type','image'))
                        app.sliceImg = [];
                    end
                    app.SliceSpinner_2Label.Visible = 'off';
                    app.SliceSpinner_2Label.Enable = 'off';
                    app.SliceSpinner_2.Visible = 'off';
                    app.SliceSpinner_2.Enable = 'off';

                    app.MapVolumetricanalysis.Enable = 'on';

                    app.VisOptionsApp.projectionDropDown.Enable = 'on';
                    app.VisOptionsApp.projectionDropDown_Label.Enable = 'on';
                    app.VisOptionsApp.VisPts_Label.Visible = 'off';
                    app.VisOptionsApp.VisPts_Label.Enable = 'off';
                    app.VisOptionsApp.VisPts.Visible = 'off';
                    app.VisOptionsApp.VisPts.Enable = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Visible = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Enable = 'off';
                    app.VisOptionsApp.show_planes_checkbox.Value = 0;
                    showContoursIfEnabled(app, []);
                    app.VisOptionsApp.PathlineLengthLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineLengthLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineLengthEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineLengthEditField.Enable = 'off';
                    app.VisOptionsApp.PathlineReleaseLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineReleaseLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineReleaseEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineReleaseEditField.Enable = 'off';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Visible = 'off';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Enable = 'off';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Visible = 'off';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Enable = 'off';
                    app.VisOptionsApp.surfaceDropDown.Items = {'none','3D surface','segmentation surface'};
                    app.VisTypeDropDown.Items = {'Vectors','Streamlines'};
                    % Pathlines not available in segmentation mode
                    if strcmp(app.VisTypeDropDown.Value,'Pathlines')
                        app.VisTypeDropDown.Value = 'Vectors';
                    end
                case 'centerline contours'
                    if ~isempty(app.sliceImg)
                        delete(findall(app.VisualizationPlot,'Type','image'))
                        app.sliceImg = [];
                    end
                    app.SliceSpinner_2Label.Visible = 'off';
                    app.SliceSpinner_2Label.Enable = 'off';
                    app.SliceSpinner_2.Visible = 'off';
                    app.SliceSpinner_2.Enable = 'off';

                    app.MapVolumetricanalysis.Enable = 'on';

                    app.VisOptionsApp.projectionDropDown.Enable = 'on';
                    app.VisOptionsApp.projectionDropDown_Label.Enable = 'on';
                    app.VisOptionsApp.VisPts_Label.Visible = 'on';
                    app.VisOptionsApp.VisPts_Label.Enable = 'on';
                    app.VisOptionsApp.VisPts.Visible = 'on';
                    app.VisOptionsApp.VisPts.Enable = 'on';
                    app.VisOptionsApp.show_planes_checkbox.Visible = 'on';
                    app.VisOptionsApp.show_planes_checkbox.Enable = 'on';
                    app.VisOptionsApp.PathlineLengthLabel.Visible = 'on';
                    app.VisOptionsApp.PathlineLengthLabel.Enable = 'on';
                    app.VisOptionsApp.PathlineLengthEditField.Visible = 'on';
                    app.VisOptionsApp.PathlineLengthEditField.Enable = 'on';
                    app.VisOptionsApp.PathlineReleaseLabel.Visible = 'on';
                    app.VisOptionsApp.PathlineReleaseLabel.Enable = 'on';
                    app.VisOptionsApp.PathlineReleaseEditField.Visible = 'on';
                    app.VisOptionsApp.PathlineReleaseEditField.Enable = 'on';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Visible = 'on';
                    app.VisOptionsApp.PathlineTimeInterpLabel.Enable = 'on';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Visible = 'on';
                    app.VisOptionsApp.PathlineTimeInterpEditField.Enable = 'on';
                    app.VisOptionsApp.VisPts_Label.Text = sprintf('contour points\n[1:%i]',length(app.branchActual));
                    updateVisSourcesUI(app);
                    app.VisOptionsApp.surfaceDropDown.Items = {'none','3D surface','segmentation surface'};
                    if ~app.isSegmentationLoaded
                        app.VisOptionsApp.surfaceDropDown.Value = '3D surface';
                    end
                    app.VisTypeDropDown.Items = {'Vectors','Streamlines','Pathlines'};
            end
            if ~strcmp(app.VisTypeDropDown.Value,'Pathlines')
                app.setTimeframeMax(app.nframes);
            end
            app.isStreamsChanged.Value = 1;
            app.isPathlinesChanged.Value = 1;
            % Delete existing streamPatch surfaces — the new mode will produce
            % a different padded length so the old surface dimensions are invalid.
            if ~isempty(app.streamPatch)
                try; delete(app.streamPatch); catch; end
                app.streamPatch = [];
            end
            % Delete existing pathline patches on mode switch
            if ~isempty(app.pathlinePatch)
                try; delete(app.pathlinePatch); catch; end
                app.pathlinePatch = [];
            end
            % Invalidate interpolant cache when vis source changes
            app.pathlineInterp = [];
            updateVisualization(app);
            viewMap(app);
        end

        % Value changed function: ParameterDropDown
        function PWVTypeValueChanged(app, ~)
            if any(cellfun(@(s) ~isempty(strfind(s, app.PWVType.Value)), {'Wavelet'; 'Cross-correlation'; 'Jarvis XCorr'}))
                app.findBestFit_checkbox.Enable = 'on';
            else
                app.findBestFit_checkbox.Value = 0;
                app.findBestFit_checkbox.Enable = 'off';
            end
        end

        % Button pushed function: ManualsegmentationupdateButton
        function ManualsegmentationupdateButtonPushed(app, ~)
            if app.isSegmentationLoaded
                % grab current segmentations, angio and put into imtool3d
                if app.isTimeResolvedSeg
                    currSeg = app.aorta_seg(:,:,:,app.SegTimeframeSpinner.Value);
                else
                    currSeg = app.aorta_seg;
                    activeIdx = app.getActiveMaskIndices();
                    currSeg = currSeg(:,:,:,activeIdx);
                end
            else
                currSeg = app.segment;
            end

            clear tool
            tool = imtool3D_3planes(app.angio,currSeg);
            tool.setAspectRatio(app.pixdim); % set voxel size
            tool.setNiftiExport(@(sz) app.niftiExportInfo(sz)); % saved nifti masks get orientation and voxel size
            h = tool.getTool;
            h(1).setOrient(0); h(2).setOrient(0);  h(3).setOrient(0);

            waitfor(tool.getHandles.fig);
            h = tool.getTool;
            if app.isSegmentationLoaded
                if app.isTimeResolvedSeg
                    app.aorta_seg(:,:,:,app.SegTimeframeSpinner.Value) = h.getMaskOutput(1);
                else
                    ctMask = 0;
                    for ii = 1:length(activeIdx)
                        if activeIdx(ii)
                            ctMask = ctMask+1;
                            app.aorta_seg(:,:,:,ii) = h.getMaskOutput(ctMask);
                        end
                    end
                end
            else
                app.segment = h.getMaskOutput(1);
            end

            View3DSegmentation(app);
            m_xstart = 1; m_ystart = 1; m_zstart = 1;
            m_xstop = app.res(1); m_ystop = app.res(2); m_zstop = app.res(3);

            updateMIPs(app);

            if ~app.isRawDataCropped
                app.AutoCropButton.Visible = 'on';      % crop the data around the updated segmentation
            end
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create FlowProcessingUIFigure and hide until all components are created
            app.FlowProcessingUIFigure = uifigure('Visible', 'off');
            app.FlowProcessingUIFigure.Color = [1 1 1];
            app.FlowProcessingUIFigure.Colormap = [0.2431 0.149 0.6588;0.251 0.1647 0.7059;0.2588 0.1804 0.7529;0.2627 0.1961 0.7961;0.2706 0.2157 0.8353;0.2745 0.2353 0.8706;0.2784 0.2549 0.898;0.2784 0.2784 0.9216;0.2824 0.302 0.9412;0.2824 0.3216 0.9569;0.2784 0.3451 0.9725;0.2745 0.3686 0.9843;0.2706 0.3882 0.9922;0.2588 0.4118 0.9961;0.2431 0.4353 1;0.2196 0.4588 0.9961;0.1961 0.4863 0.9882;0.1843 0.5059 0.9804;0.1804 0.5294 0.9686;0.1765 0.549 0.9529;0.1686 0.5686 0.9373;0.1529 0.5922 0.9216;0.1451 0.6078 0.9098;0.1373 0.6275 0.898;0.1255 0.6471 0.8902;0.1098 0.6627 0.8745;0.0941 0.6784 0.8588;0.0706 0.6941 0.8392;0.0314 0.7098 0.8157;0.0039 0.7216 0.7922;0.0078 0.7294 0.7647;0.0431 0.7412 0.7412;0.098 0.749 0.7137;0.1412 0.7569 0.6824;0.1725 0.7686 0.6549;0.1922 0.7765 0.6235;0.2157 0.7843 0.5922;0.2471 0.7922 0.5569;0.2902 0.7961 0.5176;0.3412 0.8 0.4784;0.3922 0.8039 0.4353;0.4471 0.8039 0.3922;0.5059 0.8 0.349;0.5608 0.7961 0.3059;0.6157 0.7882 0.2627;0.6706 0.7804 0.2235;0.7255 0.7686 0.1922;0.7725 0.7608 0.1647;0.8196 0.749 0.1529;0.8627 0.7412 0.1608;0.902 0.7333 0.1765;0.9412 0.7294 0.2118;0.9725 0.7294 0.2392;0.9961 0.7451 0.2353;0.9961 0.7647 0.2196;0.9961 0.7882 0.2039;0.9882 0.8118 0.1882;0.9804 0.8392 0.1765;0.9686 0.8627 0.1647;0.9608 0.8902 0.1529;0.9608 0.9137 0.1412;0.9647 0.9373 0.1255;0.9686 0.9608 0.1059;0.9765 0.9843 0.0824];
            app.FlowProcessingUIFigure.Position = [357 92 1234 760];
            app.FlowProcessingUIFigure.Name = '4D Flow Processing Tool';
            app.FlowProcessingUIFigure.WindowButtonDownFcn = createCallbackFcn(app, @FlowProcessingUIFigureWindowButtonDown, true);
            app.FlowProcessingUIFigure.WindowScrollWheelFcn = createCallbackFcn(app, @FlowProcessingUIFigureScrollWheel, true);
            app.FlowProcessingUIFigure.KeyPressFcn = createCallbackFcn(app, @FlowProcessingUIFigureKeyPress, true);

            % Create TabGroup
            app.TabGroup = uitabgroup(app.FlowProcessingUIFigure);
            app.TabGroup.TabLocation = 'bottom';
            app.TabGroup.SelectionChangedFcn = createCallbackFcn(app, @TabGroupSelectionChanged, true);
            app.TabGroup.Position = [1 1 1234 760];

            % Create LoadingandPreprocessingTab
            app.LoadingandPreprocessingTab = uitab(app.TabGroup);
            app.LoadingandPreprocessingTab.Title = 'Loading and Preprocessing';
            app.LoadingandPreprocessingTab.BackgroundColor = [1 1 1];

            % Create LoadDataPanel
            app.LoadDataPanel = uipanel(app.LoadingandPreprocessingTab);
            app.LoadDataPanel.BorderType = 'none';
            app.LoadDataPanel.TitlePosition = 'centertop';
            app.LoadDataPanel.Title = 'Load Data';
            app.LoadDataPanel.BackgroundColor = [1 1 1];
            app.LoadDataPanel.FontName = 'SansSerif';
            app.LoadDataPanel.FontWeight = 'bold';
            app.LoadDataPanel.FontSize = 16;
            app.LoadDataPanel.Position = [1 496 617 240];

            % Create LoadDataButton
            app.LoadDataButton = uibutton(app.LoadDataPanel, 'push');
            app.LoadDataButton.ButtonPushedFcn = createCallbackFcn(app, @LoadDataButtonPushed, true);
            app.LoadDataButton.FontName = 'SansSerif';
            app.LoadDataButton.FontSize = 16;
            app.LoadDataButton.Tooltip = {'load 4D flow reconstructed data (parrec or mrStruct)'};
            app.LoadDataButton.Position = [210 180 198 28];
            app.LoadDataButton.Text = 'Load 4D flow Data';

            % Create ViewDataButton
            app.ViewDataButton = uibutton(app.LoadDataPanel, 'push');
            app.ViewDataButton.ButtonPushedFcn = createCallbackFcn(app, @ViewDataButtonPushed, true);
            app.ViewDataButton.FontName = 'SansSerif';
            app.ViewDataButton.FontSize = 16;
            app.ViewDataButton.Tooltip = {'view loaded 4D flow (mag, velocity) reconstructed data'};
            app.ViewDataButton.Position = [430 180 120 28];
            app.ViewDataButton.Enable = 'off';
            app.ViewDataButton.Text = 'View Data';

            % Create DataDirectoryEditFieldLabel
            app.DataDirectoryEditFieldLabel = uilabel(app.LoadDataPanel);
            app.DataDirectoryEditFieldLabel.HorizontalAlignment = 'right';
            app.DataDirectoryEditFieldLabel.FontName = 'SansSerif';
            app.DataDirectoryEditFieldLabel.FontSize = 9;
            app.DataDirectoryEditFieldLabel.Position = [6 147 63 22];
            app.DataDirectoryEditFieldLabel.Text = 'Data Directory';

            % Create DataDirectoryEditField
            app.DataDirectoryEditField = uieditfield(app.LoadDataPanel, 'text');
            app.DataDirectoryEditField.Editable = 'off';
            app.DataDirectoryEditField.FontName = 'SansSerif';
            app.DataDirectoryEditField.FontSize = 9;
            app.DataDirectoryEditField.Position = [77 147 531 22];

            % Create LoadSegmentationButton
            app.LoadSegmentationButton = uibutton(app.LoadDataPanel, 'push');
            app.LoadSegmentationButton.ButtonPushedFcn = createCallbackFcn(app, @LoadSegmentationButtonPushed, true);
            app.LoadSegmentationButton.FontName = 'SansSerif';
            app.LoadSegmentationButton.FontSize = 16;
            app.LoadSegmentationButton.Tooltip = {'choose folder with segmentation dicoms (from nnUNET or Mimics)'};
            app.LoadSegmentationButton.Position = [68 107 213 28];
            app.LoadSegmentationButton.Text = 'Load Segmentation';

            % Create SegmentationDirectoryEditFieldLabel
            app.SegmentationDirectoryEditFieldLabel = uilabel(app.LoadDataPanel);
            app.SegmentationDirectoryEditFieldLabel.HorizontalAlignment = 'right';
            app.SegmentationDirectoryEditFieldLabel.FontName = 'SansSerif';
            app.SegmentationDirectoryEditFieldLabel.FontSize = 9;
            app.SegmentationDirectoryEditFieldLabel.Position = [6 75 100 22];
            app.SegmentationDirectoryEditFieldLabel.Text = 'Segmentation Directory';

            % Create SegmentationDirectoryEditField
            app.SegmentationDirectoryEditField = uieditfield(app.LoadDataPanel, 'text');
            app.SegmentationDirectoryEditField.Editable = 'off';
            app.SegmentationDirectoryEditField.FontName = 'SansSerif';
            app.SegmentationDirectoryEditField.FontSize = 9;
            app.SegmentationDirectoryEditField.Position = [121 75 486 22];

            % Create ScanInfoTable
            app.ScanInfoTable = uitable(app.LoadDataPanel);
            app.ScanInfoTable.ColumnName = {'matrix'; 'resolution (mm)'; 'time resolution (ms)'; 'cardiac frames'; 'venc (cm/s)'};
            app.ScanInfoTable.RowName = {};
            app.ScanInfoTable.ColumnSortable = [false false false false false];
            app.ScanInfoTable.ColumnEditable = [false false false false false];
            app.ScanInfoTable.FontName = 'SansSerif';
            app.ScanInfoTable.FontSize = 10;
            app.ScanInfoTable.Position = [25 1 570 70];

            % Create FramesToUseLabel
            app.FramesToUseLabel = uilabel(app.LoadDataPanel);
            app.FramesToUseLabel.HorizontalAlignment = 'right';
            app.FramesToUseLabel.FontName = 'SansSerif';
            app.FramesToUseLabel.FontSize = 14;
            app.FramesToUseLabel.Position = [284 1 106 22];
            app.FramesToUseLabel.Text = 'frames to use: ';

            % Create FramesToUse
            app.FramesToUse = uieditfield(app.LoadDataPanel, 'text');
            app.FramesToUse.FontName = 'SansSerif';
            app.FramesToUse.ValueChangedFcn = createCallbackFcn(app, @FramesToUseValueChanged, true);
            app.FramesToUse.FontSize = 14;
            app.FramesToUse.Tooltip = {'manually set the frames to use for processing'};
            app.FramesToUse.Enable = 'off';
            app.FramesToUse.Position = [411 1 150 22];

            % Create AutoCropButton
            app.AutoCropButton = uibutton(app.LoadDataPanel, 'push');
            app.AutoCropButton.ButtonPushedFcn = createCallbackFcn(app, @AutoCropButtonPushed, true);
            app.AutoCropButton.FontName = 'SansSerif';
            app.AutoCropButton.FontSize = 16;
            app.AutoCropButton.Tooltip = {'crop all data to the segmentation, with a 1 voxel border (disables the other crop buttons)'};
            app.AutoCropButton.Position = [346 108 213 28];
            app.AutoCropButton.Text = 'Auto-crop Data';
            app.AutoCropButton.Visible = 'off';

            % Create CropPanel
            app.CropPanel = uipanel(app.LoadingandPreprocessingTab);
            app.CropPanel.BorderType = 'none';
            app.CropPanel.TitlePosition = 'centertop';
            app.CropPanel.Title = 'Crop';
            app.CropPanel.BackgroundColor = [1 1 1];
            app.CropPanel.FontName = 'SansSerif';
            app.CropPanel.FontWeight = 'bold';
            app.CropPanel.FontSize = 16;
            app.CropPanel.Position = [1 128 617 369];

            % Create AxesX
            app.AxesX = uiaxes(app.CropPanel);
            app.AxesX.XColor = 'none';
            app.AxesX.XTick = 0;
            app.AxesX.YColor = 'none';
            app.AxesX.YTick = 0;
            app.AxesX.Position = [11 95 200 200];

            % Create AxesY
            app.AxesY = uiaxes(app.CropPanel);
            app.AxesY.XColor = 'none';
            app.AxesY.XTick = [];
            app.AxesY.YColor = 'none';
            app.AxesY.YTick = [];
            app.AxesY.FontUnits = 'normalized';
            app.AxesY.FontSize = 0.0691244237613988;
            app.AxesY.Position = [212 95 200 200];

            % Create AxesZ
            app.AxesZ = uiaxes(app.CropPanel);
            app.AxesZ.XColor = 'none';
            app.AxesZ.XTick = [];
            app.AxesZ.YColor = 'none';
            app.AxesZ.YTick = [];
            app.AxesZ.Position = [412 95 200 200];

            % Create CropInfoTable
            app.CropInfoTable = uitable(app.CropPanel);
            app.CropInfoTable.ColumnName = {'cropped values'};
            app.CropInfoTable.RowName = {'x';'y';'z'};
            app.CropInfoTable.ColumnSortable = false;
            app.CropInfoTable.ColumnEditable = false;
            app.CropInfoTable.FontName = 'SansSerif';
            app.CropInfoTable.FontSize = 12;
            app.CropInfoTable.Position = [45 6 160 100];

            % Create CropButton
            app.CropButton = uibutton(app.CropPanel, 'push');
            app.CropButton.ButtonPushedFcn = createCallbackFcn(app, @CropButtonPushed, true);
            app.CropButton.IconAlignment = 'center';
            app.CropButton.FontName = 'SansSerif';
            app.CropButton.FontSize = 16;
            app.CropButton.Position = [65 303 93 28];
            app.CropButton.Text = 'Crop';

            % Create CropButton_2
            app.CropButton_2 = uibutton(app.CropPanel, 'push');
            app.CropButton_2.ButtonPushedFcn = createCallbackFcn(app, @CropButton_2Pushed, true);
            app.CropButton_2.IconAlignment = 'center';
            app.CropButton_2.FontName = 'SansSerif';
            app.CropButton_2.FontSize = 16;
            app.CropButton_2.Position = [266 303 93 28];
            app.CropButton_2.Text = 'Crop';

            % Create CropButton_3
            app.CropButton_3 = uibutton(app.CropPanel, 'push');
            app.CropButton_3.ButtonPushedFcn = createCallbackFcn(app, @CropButton_3Pushed, true);
            app.CropButton_3.IconAlignment = 'center';
            app.CropButton_3.FontName = 'SansSerif';
            app.CropButton_3.FontSize = 16;
            app.CropButton_3.Position = [466 303 93 28];
            app.CropButton_3.Text = 'Crop';

            % Create AdjustthresholdSliderLabel
            app.AdjustthresholdSliderLabel = uilabel(app.CropPanel);
            app.AdjustthresholdSliderLabel.HorizontalAlignment = 'right';
            app.AdjustthresholdSliderLabel.FontName = 'SansSerif';
            app.AdjustthresholdSliderLabel.FontSize = 14;
            app.AdjustthresholdSliderLabel.Tooltip = {'the number of standard deviations outside of the background signal'};
            app.AdjustthresholdSliderLabel.Position = [284 34 106 22];
            app.AdjustthresholdSliderLabel.Text = 'Adjust threshold';

            % Create AdjustthresholdSlider
            app.AdjustthresholdSlider = uislider(app.CropPanel);
            app.AdjustthresholdSlider.Limits = [0.5 4];
            app.AdjustthresholdSlider.MajorTicks = [1 2 3 4];
            app.AdjustthresholdSlider.ValueChangedFcn = createCallbackFcn(app, @AdjustthresholdSliderValueChanged, true);
            app.AdjustthresholdSlider.MinorTicks = [0.6 0.8 1.2 1.4 1.6 1.8 2.2 2.4 2.6 2.8 3.2 3.4 3.6 3.8];
            app.AdjustthresholdSlider.FontName = 'SansSerif';
            app.AdjustthresholdSlider.Position = [411 43 150 3];
            app.AdjustthresholdSlider.Value = 2;

            % Create FinishedCroppingButton
            app.FinishedCroppingButton = uibutton(app.CropPanel, 'push');
            app.FinishedCroppingButton.ButtonPushedFcn = createCallbackFcn(app, @FinishedCroppingButtonPushed, true);
            app.FinishedCroppingButton.IconAlignment = 'center';
            app.FinishedCroppingButton.FontName = 'SansSerif';
            app.FinishedCroppingButton.FontSize = 16;
            app.FinishedCroppingButton.Position = [237 59 150 28];
            app.FinishedCroppingButton.Text = 'Finished Cropping';

            % Create DVisualizationPanel
            app.DVisualizationPanel = uipanel(app.LoadingandPreprocessingTab);
            app.DVisualizationPanel.BorderType = 'none';
            app.DVisualizationPanel.TitlePosition = 'centertop';
            app.DVisualizationPanel.Title = '3D Visualization';
            app.DVisualizationPanel.BackgroundColor = [1 1 1];
            app.DVisualizationPanel.FontName = 'SansSerif';
            app.DVisualizationPanel.FontWeight = 'bold';
            app.DVisualizationPanel.FontSize = 16;
            app.DVisualizationPanel.Position = [617 6 615 730];

            % Create View3D
            app.View3D = uiaxes(app.DVisualizationPanel);
            app.View3D.View = [0 0];
            app.View3D.Projection = 'perspective';
            app.View3D.GridLineStyle = 'none';
            app.View3D.MinorGridLineStyle = 'none';
            app.View3D.XColor = 'none';
            app.View3D.XTick = [];
            app.View3D.YColor = 'none';
            app.View3D.YTick = [];
            app.View3D.ZColor = 'none';
            app.View3D.Position = [8 9 598 691];
            app.View3D.PickableParts = 'all';

            % Create ResetRotation
            app.ResetRotation = uibutton(app.DVisualizationPanel, 'push');
            app.ResetRotation.ButtonPushedFcn = createCallbackFcn(app, @ResetRotationButtonPushed, true);
            app.ResetRotation.IconAlignment = 'center';
            app.ResetRotation.FontName = 'SansSerif';
            app.ResetRotation.FontSize = 16;
            app.ResetRotation.Tooltip = {'Reset view (rotation and zoom)'; 'drag the 3D view to rotate, scroll to zoom, middle-button drag to pan'; 'shortcut ''r'''};
            app.ResetRotation.Position = [9 672 100 28];
            app.ResetRotation.Text = 'Reset view';

            % Create TimeframeSpinner_4Label
            app.TimeframeSpinner_4Label = uilabel(app.DVisualizationPanel);
            app.TimeframeSpinner_4Label.HorizontalAlignment = 'right';
            app.TimeframeSpinner_4Label.FontName = 'SansSerif';
            app.TimeframeSpinner_4Label.FontSize = 14;
            app.TimeframeSpinner_4Label.Position = [533 37 76 22];
            app.TimeframeSpinner_4Label.Text = 'Time frame';

            % Create SegTimeframeSpinner
            app.SegTimeframeSpinner = uispinner(app.DVisualizationPanel);
            app.SegTimeframeSpinner.ValueChangedFcn = createCallbackFcn(app, @SegTimeframeSpinnerValueChanged, true);
            app.SegTimeframeSpinner.FontName = 'SansSerif';
            app.SegTimeframeSpinner.FontSize = 14;
            app.SegTimeframeSpinner.Enable = 'off';
            app.SegTimeframeSpinner.Tooltip = {''};
            app.SegTimeframeSpinner.Position = [549 12 60 22];
            app.SegTimeframeSpinner.Value = 1;

            % Create flipsegud
            app.flipsegud = uicheckbox(app.DVisualizationPanel);
            app.flipsegud.ValueChangedFcn = createCallbackFcn(app, @flipsegudValueChanged, true);
            app.flipsegud.Visible = 'off';
            app.flipsegud.Tooltip = {'flip segmentation (if slice direction was wrong)'};
            app.flipsegud.Text = 'up/down';
            app.flipsegud.FontName = 'SansSerif';
            app.flipsegud.FontSize = 14;
            app.flipsegud.Position = [491 664 75 22];

            % Create flipseglr
            app.flipseglr = uicheckbox(app.DVisualizationPanel);
            app.flipseglr.ValueChangedFcn = createCallbackFcn(app, @flipseglrValueChanged, true);
            app.flipseglr.Visible = 'off';
            app.flipseglr.Tooltip = {'flip segmentation (if slice direction was wrong)'};
            app.flipseglr.Text = 'left/right';
            app.flipseglr.FontName = 'SansSerif';
            app.flipseglr.FontSize = 14;
            app.flipseglr.Position = [491 643 72 22];

            % Create flipsegio
            app.flipsegio = uicheckbox(app.DVisualizationPanel);
            app.flipsegio.ValueChangedFcn = createCallbackFcn(app, @flipsegioValueChanged, true);
            app.flipsegio.Visible = 'off';
            app.flipsegio.Tooltip = {'flip segmentation (if slice direction was wrong)'};
            app.flipsegio.Text = 'in/out';
            app.flipsegio.FontName = 'SansSerif';
            app.flipsegio.FontSize = 14;
            app.flipsegio.Position = [491 622 56 22];

            % Create flipSegLabel
            app.flipSegLabel = uilabel(app.DVisualizationPanel);
            app.flipSegLabel.HorizontalAlignment = 'right';
            app.flipSegLabel.FontName = 'SansSerif';
            app.flipSegLabel.FontSize = 14;
            app.flipSegLabel.Visible = 'off';
            app.flipSegLabel.Tooltip = {'the number of standard deviations outside of the background signal'};
            app.flipSegLabel.Position = [494 685 116 22];
            app.flipSegLabel.Text = 'Flip segmentation';

            % Create ManualsegmentationupdateButton
            app.ManualsegmentationupdateButton = uibutton(app.DVisualizationPanel, 'push');
            app.ManualsegmentationupdateButton.ButtonPushedFcn = createCallbackFcn(app, @ManualsegmentationupdateButtonPushed, true);
            app.ManualsegmentationupdateButton.FontName = 'SansSerif';
            app.ManualsegmentationupdateButton.FontSize = 16;
            app.ManualsegmentationupdateButton.Tooltip = {'update loaded segmenation with imtool3d'};
            app.ManualsegmentationupdateButton.Position = [198 28 224 28];
            app.ManualsegmentationupdateButton.Text = 'Manual segmentation update';
            app.ManualsegmentationupdateButton.Visible = 'off';

            % Create MaskLabel
            app.MaskLabel = uilabel(app.DVisualizationPanel);
            app.MaskLabel.HorizontalAlignment = 'right';
            app.MaskLabel.FontName = 'SansSerif';
            app.MaskLabel.FontSize = 14;
            app.MaskLabel.Visible = 'off';
            app.MaskLabel.Tooltip = {'the number of standard deviations outside of the background signal'};
            app.MaskLabel.Position = [129 -1 59 22];
            app.MaskLabel.Text = 'Mask: ';

            % Create mask1
            app.mask1 = uicheckbox(app.DVisualizationPanel);
            app.mask1.ValueChangedFcn = createCallbackFcn(app, @mask1ValueChanged, true);
            app.mask1.Visible = 'off';
            app.mask1.Text = '1';
            app.mask1.FontName = 'SansSerif';
            app.mask1.FontSize = 14;
            app.mask1.Position = [191 -1 30 22];

            % Create mask2
            app.mask2 = uicheckbox(app.DVisualizationPanel);
            app.mask2.ValueChangedFcn = createCallbackFcn(app, @mask2ValueChanged, true);
            app.mask2.Visible = 'off';
            app.mask2.Text = '2';
            app.mask2.FontName = 'SansSerif';
            app.mask2.FontSize = 14;
            app.mask2.Position = [218 -1 30 22];

            % Create mask3
            app.mask3 = uicheckbox(app.DVisualizationPanel);
            app.mask3.ValueChangedFcn = createCallbackFcn(app, @mask3ValueChanged, true);
            app.mask3.Visible = 'off';
            app.mask3.Text = '3';
            app.mask3.FontName = 'SansSerif';
            app.mask3.FontSize = 14;
            app.mask3.Position = [245 -1 30 22];

            % Create mask4
            app.mask4 = uicheckbox(app.DVisualizationPanel);
            app.mask4.ValueChangedFcn = createCallbackFcn(app, @mask4ValueChanged, true);
            app.mask4.Visible = 'off';
            app.mask4.Text = '4';
            app.mask4.FontName = 'SansSerif';
            app.mask4.FontSize = 14;
            app.mask4.Position = [272 -1 30 22];

            % Create mask5
            app.mask5 = uicheckbox(app.DVisualizationPanel);
            app.mask5.ValueChangedFcn = createCallbackFcn(app, @mask5ValueChanged, true);
            app.mask5.Visible = 'off';
            app.mask5.Text = '5';
            app.mask5.FontName = 'SansSerif';
            app.mask5.FontSize = 14;
            app.mask5.Position = [299 -1 30 22];

            % Create mask6
            app.mask6 = uicheckbox(app.DVisualizationPanel);
            app.mask6.ValueChangedFcn = createCallbackFcn(app, @mask6ValueChanged, true);
            app.mask6.Visible = 'off';
            app.mask6.Text = '6';
            app.mask6.FontName = 'SansSerif';
            app.mask6.FontSize = 14;
            app.mask6.Position = [327 -1 30 22];

            % Create mask7
            app.mask7 = uicheckbox(app.DVisualizationPanel);
            app.mask7.ValueChangedFcn = createCallbackFcn(app, @mask7ValueChanged, true);
            app.mask7.Visible = 'off';
            app.mask7.Text = '7';
            app.mask7.FontName = 'SansSerif';
            app.mask7.FontSize = 14;
            app.mask7.Position = [355 -1 30 22];

            % Create mask8
            app.mask8 = uicheckbox(app.DVisualizationPanel);
            app.mask8.ValueChangedFcn = createCallbackFcn(app, @mask8ValueChanged, true);
            app.mask8.Visible = 'off';
            app.mask8.Text = '8';
            app.mask8.FontName = 'SansSerif';
            app.mask8.FontSize = 14;
            app.mask8.Position = [383 -1 30 22];

            % Create mask9
            app.mask9 = uicheckbox(app.DVisualizationPanel);
            app.mask9.ValueChangedFcn = createCallbackFcn(app, @mask9ValueChanged, true);
            app.mask9.Visible = 'off';
            app.mask9.Text = '9';
            app.mask9.FontName = 'SansSerif';
            app.mask9.FontSize = 14;
            app.mask9.Position = [411 -1 30 22];

            % Create mask10
            app.mask10 = uicheckbox(app.DVisualizationPanel);
            app.mask10.ValueChangedFcn = createCallbackFcn(app, @mask10ValueChanged, true);
            app.mask10.Visible = 'off';
            app.mask10.Text = '10';
            app.mask10.FontName = 'SansSerif';
            app.mask10.FontSize = 14;
            app.mask10.Position = [439 -1 38 22];

            % Create ProcessingPanel
            app.ProcessingPanel = uipanel(app.LoadingandPreprocessingTab);
            app.ProcessingPanel.BorderType = 'none';
            app.ProcessingPanel.TitlePosition = 'centertop';
            app.ProcessingPanel.Title = 'Processing';
            app.ProcessingPanel.BackgroundColor = [1 1 1];
            app.ProcessingPanel.FontName = 'SansSerif';
            app.ProcessingPanel.FontWeight = 'bold';
            app.ProcessingPanel.FontSize = 16;
            app.ProcessingPanel.Position = [1 1 617 60];

            % Create FlowPushButton
            app.FlowPushButton = uibutton(app.ProcessingPanel, 'push');
            app.FlowPushButton.ButtonPushedFcn = createCallbackFcn(app, @FlowPushButtonButtonPushed, true);
            app.FlowPushButton.IconAlignment = 'left';
            app.FlowPushButton.FontName = 'SansSerif';
            app.FlowPushButton.FontSize = 16;
            app.FlowPushButton.Tooltip = {'extract centerlines, calculate flows'};
            app.FlowPushButton.Position = [355 6 187 28];
            app.FlowPushButton.Text = 'Flow';

            % Create MapsPushButton
            app.MapsPushButton = uibutton(app.ProcessingPanel, 'push');
            app.MapsPushButton.ButtonPushedFcn = createCallbackFcn(app, @MapsPushButtonPushed, true);
            app.MapsPushButton.FontName = 'SansSerif';
            app.MapsPushButton.FontSize = 16;
            app.MapsPushButton.Tooltip = {'calculate and display mapped parameters'};
            app.MapsPushButton.Position = [69 6 187 28];
            app.MapsPushButton.Text = 'Maps';

            % Create CorrectionsPanel
            app.CorrectionsPanel = uipanel(app.LoadingandPreprocessingTab);
            app.CorrectionsPanel.TitlePosition = 'centertop';
            app.CorrectionsPanel.Title = 'Corrections';
            app.CorrectionsPanel.BackgroundColor = [1 1 1];
            app.CorrectionsPanel.FontName = 'SansSerif';
            app.CorrectionsPanel.FontWeight = 'bold';
            app.CorrectionsPanel.FontSize = 16;
            app.CorrectionsPanel.Position = [1 61 617 60];

            % Create VelocityUnwrapping
            app.VelocityUnwrapping = uibutton(app.CorrectionsPanel, 'push');
            app.VelocityUnwrapping.ButtonPushedFcn = createCallbackFcn(app, @VelocityUnwrappingButtonPushed, true);
            app.VelocityUnwrapping.FontName = 'SansSerif';
            app.VelocityUnwrapping.FontSize = 16;
            app.VelocityUnwrapping.Tooltip = {'open velocity unwrapping tab'};
            app.VelocityUnwrapping.Position = [69 4 187 28];
            app.VelocityUnwrapping.Text = 'Velocity Unwrapping';

            % Create DFW
            app.DFW = uibutton(app.CorrectionsPanel, 'push');
            app.DFW.ButtonPushedFcn = createCallbackFcn(app, @DFWButtonPushed, true);
            app.DFW.FontName = 'SansSerif';
            app.DFW.FontSize = 16;
            app.DFW.Tooltip = {'perform divergence free wavelet correction'};
            app.DFW.Position = [355 4 187 28];
            app.DFW.Text = 'Divergence Free';

            % Create VelocityUnwrappingTab
            app.VelocityUnwrappingTab = uitab(app.TabGroup);
            app.VelocityUnwrappingTab.Title = 'Velocity Unwrapping';
            app.VelocityUnwrappingTab.BackgroundColor = [1 1 1];

            % Create Unwrap_2
            app.Unwrap_2 = uiaxes(app.VelocityUnwrappingTab);
            app.Unwrap_2.FontName = 'SansSerif';
            app.Unwrap_2.Colormap = [0.2431 0.149 0.6588;0.251 0.1647 0.7059;0.2588 0.1804 0.7529;0.2627 0.1961 0.7961;0.2706 0.2157 0.8353;0.2745 0.2353 0.8706;0.2784 0.2549 0.898;0.2784 0.2784 0.9216;0.2824 0.302 0.9412;0.2824 0.3216 0.9569;0.2784 0.3451 0.9725;0.2745 0.3686 0.9843;0.2706 0.3882 0.9922;0.2588 0.4118 0.9961;0.2431 0.4353 1;0.2196 0.4588 0.9961;0.1961 0.4863 0.9882;0.1843 0.5059 0.9804;0.1804 0.5294 0.9686;0.1765 0.549 0.9529;0.1686 0.5686 0.9373;0.1529 0.5922 0.9216;0.1451 0.6078 0.9098;0.1373 0.6275 0.898;0.1255 0.6471 0.8902;0.1098 0.6627 0.8745;0.0941 0.6784 0.8588;0.0706 0.6941 0.8392;0.0314 0.7098 0.8157;0.0039 0.7216 0.7922;0.0078 0.7294 0.7647;0.0431 0.7412 0.7412;0.098 0.749 0.7137;0.1412 0.7569 0.6824;0.1725 0.7686 0.6549;0.1922 0.7765 0.6235;0.2157 0.7843 0.5922;0.2471 0.7922 0.5569;0.2902 0.7961 0.5176;0.3412 0.8 0.4784;0.3922 0.8039 0.4353;0.4471 0.8039 0.3922;0.5059 0.8 0.349;0.5608 0.7961 0.3059;0.6157 0.7882 0.2627;0.6706 0.7804 0.2235;0.7255 0.7686 0.1922;0.7725 0.7608 0.1647;0.8196 0.749 0.1529;0.8627 0.7412 0.1608;0.902 0.7333 0.1765;0.9412 0.7294 0.2118;0.9725 0.7294 0.2392;0.9961 0.7451 0.2353;0.9961 0.7647 0.2196;0.9961 0.7882 0.2039;0.9882 0.8118 0.1882;0.9804 0.8392 0.1765;0.9686 0.8627 0.1647;0.9608 0.8902 0.1529;0.9608 0.9137 0.1412;0.9647 0.9373 0.1255;0.9686 0.9608 0.1059;0.9765 0.9843 0.0824];
            app.Unwrap_2.XColor = 'none';
            app.Unwrap_2.XTick = [];
            app.Unwrap_2.YColor = 'none';
            app.Unwrap_2.YTick = [];
            app.Unwrap_2.FontSize = 14;
            app.Unwrap_2.Position = [414 59 400 563];

            % Create Unwrap_1
            app.Unwrap_1 = uiaxes(app.VelocityUnwrappingTab);
            app.Unwrap_1.FontName = 'SansSerif';
            app.Unwrap_1.Colormap = [0.2431 0.149 0.6588;0.251 0.1647 0.7059;0.2588 0.1804 0.7529;0.2627 0.1961 0.7961;0.2706 0.2157 0.8353;0.2745 0.2353 0.8706;0.2784 0.2549 0.898;0.2784 0.2784 0.9216;0.2824 0.302 0.9412;0.2824 0.3216 0.9569;0.2784 0.3451 0.9725;0.2745 0.3686 0.9843;0.2706 0.3882 0.9922;0.2588 0.4118 0.9961;0.2431 0.4353 1;0.2196 0.4588 0.9961;0.1961 0.4863 0.9882;0.1843 0.5059 0.9804;0.1804 0.5294 0.9686;0.1765 0.549 0.9529;0.1686 0.5686 0.9373;0.1529 0.5922 0.9216;0.1451 0.6078 0.9098;0.1373 0.6275 0.898;0.1255 0.6471 0.8902;0.1098 0.6627 0.8745;0.0941 0.6784 0.8588;0.0706 0.6941 0.8392;0.0314 0.7098 0.8157;0.0039 0.7216 0.7922;0.0078 0.7294 0.7647;0.0431 0.7412 0.7412;0.098 0.749 0.7137;0.1412 0.7569 0.6824;0.1725 0.7686 0.6549;0.1922 0.7765 0.6235;0.2157 0.7843 0.5922;0.2471 0.7922 0.5569;0.2902 0.7961 0.5176;0.3412 0.8 0.4784;0.3922 0.8039 0.4353;0.4471 0.8039 0.3922;0.5059 0.8 0.349;0.5608 0.7961 0.3059;0.6157 0.7882 0.2627;0.6706 0.7804 0.2235;0.7255 0.7686 0.1922;0.7725 0.7608 0.1647;0.8196 0.749 0.1529;0.8627 0.7412 0.1608;0.902 0.7333 0.1765;0.9412 0.7294 0.2118;0.9725 0.7294 0.2392;0.9961 0.7451 0.2353;0.9961 0.7647 0.2196;0.9961 0.7882 0.2039;0.9882 0.8118 0.1882;0.9804 0.8392 0.1765;0.9686 0.8627 0.1647;0.9608 0.8902 0.1529;0.9608 0.9137 0.1412;0.9647 0.9373 0.1255;0.9686 0.9608 0.1059;0.9765 0.9843 0.0824];
            app.Unwrap_1.XColor = 'none';
            app.Unwrap_1.XTick = [];
            app.Unwrap_1.YColor = 'none';
            app.Unwrap_1.YTick = [];
            app.Unwrap_1.FontSize = 14;
            app.Unwrap_1.Position = [5 59 400 563];

            % Create Unwrap_3
            app.Unwrap_3 = uiaxes(app.VelocityUnwrappingTab);
            app.Unwrap_3.FontName = 'SansSerif';
            app.Unwrap_3.Colormap = [0.2431 0.149 0.6588;0.251 0.1647 0.7059;0.2588 0.1804 0.7529;0.2627 0.1961 0.7961;0.2706 0.2157 0.8353;0.2745 0.2353 0.8706;0.2784 0.2549 0.898;0.2784 0.2784 0.9216;0.2824 0.302 0.9412;0.2824 0.3216 0.9569;0.2784 0.3451 0.9725;0.2745 0.3686 0.9843;0.2706 0.3882 0.9922;0.2588 0.4118 0.9961;0.2431 0.4353 1;0.2196 0.4588 0.9961;0.1961 0.4863 0.9882;0.1843 0.5059 0.9804;0.1804 0.5294 0.9686;0.1765 0.549 0.9529;0.1686 0.5686 0.9373;0.1529 0.5922 0.9216;0.1451 0.6078 0.9098;0.1373 0.6275 0.898;0.1255 0.6471 0.8902;0.1098 0.6627 0.8745;0.0941 0.6784 0.8588;0.0706 0.6941 0.8392;0.0314 0.7098 0.8157;0.0039 0.7216 0.7922;0.0078 0.7294 0.7647;0.0431 0.7412 0.7412;0.098 0.749 0.7137;0.1412 0.7569 0.6824;0.1725 0.7686 0.6549;0.1922 0.7765 0.6235;0.2157 0.7843 0.5922;0.2471 0.7922 0.5569;0.2902 0.7961 0.5176;0.3412 0.8 0.4784;0.3922 0.8039 0.4353;0.4471 0.8039 0.3922;0.5059 0.8 0.349;0.5608 0.7961 0.3059;0.6157 0.7882 0.2627;0.6706 0.7804 0.2235;0.7255 0.7686 0.1922;0.7725 0.7608 0.1647;0.8196 0.749 0.1529;0.8627 0.7412 0.1608;0.902 0.7333 0.1765;0.9412 0.7294 0.2118;0.9725 0.7294 0.2392;0.9961 0.7451 0.2353;0.9961 0.7647 0.2196;0.9961 0.7882 0.2039;0.9882 0.8118 0.1882;0.9804 0.8392 0.1765;0.9686 0.8627 0.1647;0.9608 0.8902 0.1529;0.9608 0.9137 0.1412;0.9647 0.9373 0.1255;0.9686 0.9608 0.1059;0.9765 0.9843 0.0824];
            app.Unwrap_3.XColor = 'none';
            app.Unwrap_3.XTick = [];
            app.Unwrap_3.YColor = 'none';
            app.Unwrap_3.YTick = [];
            app.Unwrap_3.FontSize = 14;
            app.Unwrap_3.Position = [823 59 400 563];

            % Create TimeframeSpinner_3Label
            app.TimeframeSpinner_3Label = uilabel(app.VelocityUnwrappingTab);
            app.TimeframeSpinner_3Label.HorizontalAlignment = 'right';
            app.TimeframeSpinner_3Label.FontName = 'SansSerif';
            app.TimeframeSpinner_3Label.FontSize = 18;
            app.TimeframeSpinner_3Label.Position = [414 643 96 22];
            app.TimeframeSpinner_3Label.Text = 'Time frame';

            % Create TimeframeSpinner_3
            app.TimeframeSpinner_3 = uispinner(app.VelocityUnwrappingTab);
            app.TimeframeSpinner_3.ValueChangedFcn = createCallbackFcn(app, @TimeframeSpinner_3ValueChanged, true);
            app.TimeframeSpinner_3.FontName = 'SansSerif';
            app.TimeframeSpinner_3.FontSize = 18;
            app.TimeframeSpinner_3.Tooltip = {'shortcut ''←'' or ''→'''};
            app.TimeframeSpinner_3.Position = [523 642 60 23];

            % Create SliceSpinner_Label
            app.SliceSpinner_Label = uilabel(app.VelocityUnwrappingTab);
            app.SliceSpinner_Label.HorizontalAlignment = 'right';
            app.SliceSpinner_Label.FontName = 'SansSerif';
            app.SliceSpinner_Label.FontSize = 18;
            app.SliceSpinner_Label.Position = [701 643 45 22];
            app.SliceSpinner_Label.Text = 'Slice';

            % Create SliceSpinner
            app.SliceSpinner = uispinner(app.VelocityUnwrappingTab);
            app.SliceSpinner.ValueChangedFcn = createCallbackFcn(app, @SliceSpinnerValueChanged, true);
            app.SliceSpinner.FontName = 'SansSerif';
            app.SliceSpinner.FontSize = 18;
            app.SliceSpinner.Tooltip = {'shortcut ''↑'' or ''↓'''};
            app.SliceSpinner.Position = [754 642 60 23];

            % Create Unwrap_automatic
            app.Unwrap_automatic = uibutton(app.VelocityUnwrappingTab, 'push');
            app.Unwrap_automatic.ButtonPushedFcn = createCallbackFcn(app, @Unwrap_automaticButtonPushed, true);
            app.Unwrap_automatic.IconAlignment = 'center';
            app.Unwrap_automatic.FontName = 'SansSerif';
            app.Unwrap_automatic.FontSize = 16;
            app.Unwrap_automatic.Tooltip = {'perform automatic unwrapping of the current slice/timepoint, assuming previous timepoint has no wrapping'};
            app.Unwrap_automatic.Position = [924 686 187 28];
            app.Unwrap_automatic.Text = 'Automatic unwrap slice';

            % Create LaplaceUnwrap
            app.LaplaceUnwrap = uibutton(app.VelocityUnwrappingTab, 'push');
            app.LaplaceUnwrap.ButtonPushedFcn = createCallbackFcn(app, @LaplaceUnwrapButtonPushed, true);
            app.LaplaceUnwrap.IconAlignment = 'center';
            app.LaplaceUnwrap.FontName = 'SansSerif';
            app.LaplaceUnwrap.FontSize = 16;
            app.LaplaceUnwrap.Tooltip = {'Perform 4D Laplacian unwrapping'};
            app.LaplaceUnwrap.Position = [924 647 187 28];
            app.LaplaceUnwrap.Text = 'Laplacian unwrapping';

            % Create Unwrap_manual_1
            app.Unwrap_manual_1 = uicheckbox(app.VelocityUnwrappingTab);
            app.Unwrap_manual_1.Tooltip = {'select voxels to unwrap'};
            app.Unwrap_manual_1.Text = 'Unwrap manually';
            app.Unwrap_manual_1.FontName = 'SansSerif';
            app.Unwrap_manual_1.FontSize = 16;
            app.Unwrap_manual_1.Position = [132 33 146 22];

            % Create Unwrap_manual_2
            app.Unwrap_manual_2 = uicheckbox(app.VelocityUnwrappingTab);
            app.Unwrap_manual_2.Tooltip = {'select voxels to unwrap'};
            app.Unwrap_manual_2.Text = 'Unwrap manually';
            app.Unwrap_manual_2.FontName = 'SansSerif';
            app.Unwrap_manual_2.FontSize = 16;
            app.Unwrap_manual_2.Position = [541 33 146 22];

            % Create Unwrap_manual_3
            app.Unwrap_manual_3 = uicheckbox(app.VelocityUnwrappingTab);
            app.Unwrap_manual_3.Tooltip = {'select voxels to unwrap'};
            app.Unwrap_manual_3.Text = 'Unwrap manually';
            app.Unwrap_manual_3.FontName = 'SansSerif';
            app.Unwrap_manual_3.FontSize = 16;
            app.Unwrap_manual_3.Position = [950 33 146 22];

            % Create Maps
            app.Maps = uitab(app.TabGroup);
            app.Maps.Title = 'Maps';
            app.Maps.BackgroundColor = [1 1 1];

            % Create MapGroup
            app.MapGroup = uipanel(app.Maps);
            app.MapGroup.BorderType = 'none';
            app.MapGroup.TitlePosition = 'centertop';
            app.MapGroup.Title = 'Map';
            app.MapGroup.BackgroundColor = [1 1 1];
            app.MapGroup.FontName = 'SansSerif';
            app.MapGroup.FontWeight = 'bold';
            app.MapGroup.FontSize = 16;
            app.MapGroup.Position = [538 18 535 702];

            % Create MapPlot
            app.MapPlot = uiaxes(app.MapGroup);
            app.MapPlot.YDir = 'reverse';
            app.MapPlot.ZDir = 'reverse';
            app.MapPlot.XColor = 'none';
            app.MapPlot.XTick = [];
            app.MapPlot.YColor = 'none';
            app.MapPlot.YTick = [];
            app.MapPlot.FontSize = 14;
            app.MapPlot.Position = [1 0 535 669];

            % Create VisualizationGroup
            app.VisualizationGroup = uipanel(app.Maps);
            app.VisualizationGroup.BorderType = 'none';
            app.VisualizationGroup.TitlePosition = 'centertop';
            app.VisualizationGroup.Title = '';
            app.VisualizationGroup.BackgroundColor = [1 1 1];
            app.VisualizationGroup.FontName = 'SansSerif';
            app.VisualizationGroup.FontWeight = 'bold';
            app.VisualizationGroup.FontSize = 16;
            app.VisualizationGroup.Position = [1 18 535 702];

            % Create VisTypeDropDown
            app.VisTypeDropDown = uidropdown(app.Maps);
            app.VisTypeDropDown.Items = {'Vectors', 'Streamlines'};
            app.VisTypeDropDown.ValueChangedFcn = createCallbackFcn(app, @VisTypeDropDownValueChanged, true);
            app.VisTypeDropDown.FontName = 'SansSerif';
            app.VisTypeDropDown.FontWeight = 'bold';
            app.VisTypeDropDown.FontSize = 16;
            app.VisTypeDropDown.Position = [150 700 125 28];
            app.VisTypeDropDown.Value = 'Vectors';

            % Create isStreamsChanged checkbox (always hidden)
            app.isStreamsChanged = uicheckbox(app.Maps);
            app.isStreamsChanged.Text = '';
            app.isStreamsChanged.FontName = 'SansSerif';
            app.isStreamsChanged.FontSize = 1;
            app.isStreamsChanged.Position = [1162 270 2 2];
            app.isStreamsChanged.Value = 1;

            % Create isPathlinesChanged checkbox (always hidden)
            app.isPathlinesChanged = uicheckbox(app.Maps);
            app.isPathlinesChanged.Text = '';
            app.isPathlinesChanged.FontName = 'SansSerif';
            app.isPathlinesChanged.FontSize = 1;
            app.isPathlinesChanged.Position = [1162 270 2 2];
            app.isPathlinesChanged.Value = 1;

            % Create VisualizationPlot
            app.VisualizationPlot = uiaxes(app.VisualizationGroup);
            app.VisualizationPlot.PickableParts = 'all';   % keep clickable (axis off) so drag-rotate works
            app.VisualizationPlot.YDir = 'reverse';
            app.VisualizationPlot.ZDir = 'reverse';
            app.VisualizationPlot.XColor = 'none';
            app.VisualizationPlot.XTick = [];
            app.VisualizationPlot.YColor = 'none';
            app.VisualizationPlot.YTick = [];
            app.VisualizationPlot.FontSize = 14;
            app.VisualizationPlot.Position = [1 0 535 669];

            % Create TimeframeSpinnerLabel
            app.TimeframeSpinnerLabel = uilabel(app.Maps);
            app.TimeframeSpinnerLabel.HorizontalAlignment = 'right';
            app.TimeframeSpinnerLabel.FontName = 'SansSerif';
            app.TimeframeSpinnerLabel.FontSize = 12;
            app.TimeframeSpinnerLabel.Enable = 'off';
            app.TimeframeSpinnerLabel.Position = [420 700 66 22];
            app.TimeframeSpinnerLabel.Text = 'Time frame';

            % Create TimeframeSpinner
            app.TimeframeSpinner = uispinner(app.Maps);
            app.TimeframeSpinner.ValueChangedFcn = createCallbackFcn(app, @TimeframeSpinnerValueChanged, true);
            app.TimeframeSpinner.FontName = 'SansSerif';
            app.TimeframeSpinner.FontSize = 12;
            app.TimeframeSpinner.Enable = 'off';
            app.TimeframeSpinner.Tooltip = {'shortcut ''←'' or ''→'''};
            app.TimeframeSpinner.Position = [489 700 50 22];

            % Create SliceSpinner_2Label
            app.SliceSpinner_2Label = uilabel(app.Maps);
            app.SliceSpinner_2Label.HorizontalAlignment = 'right';
            app.SliceSpinner_2Label.FontName = 'SansSerif';
            app.SliceSpinner_2Label.FontSize = 12;
            app.SliceSpinner_2Label.Enable = 'off';
            app.SliceSpinner_2Label.Visible = 'off';
            app.SliceSpinner_2Label.Position = [338 700 32 22];
            app.SliceSpinner_2Label.Text = 'slice';

            % Create SliceSpinner_2
            app.SliceSpinner_2 = uispinner(app.Maps);
            app.SliceSpinner_2.ValueChangedFcn = createCallbackFcn(app, @SliceSpinner_2ValueChanged, true);
            app.SliceSpinner_2.FontName = 'SansSerif';
            app.SliceSpinner_2.FontSize = 12;
            app.SliceSpinner_2.Enable = 'off';
            app.SliceSpinner_2.Visible = 'off';
            app.SliceSpinner_2.Tooltip = {'shortcut ''↑'' or ''↓'''};
            app.SliceSpinner_2.Position = [370 700 50 22];

            % Create VisOptionsDropDown
            app.VisOptionsDropDown = uidropdown(app.Maps);
            app.VisOptionsDropDown.Items = {'None', 'segmentation', 'slice-wise'};
            app.VisOptionsDropDown.ValueChangedFcn = createCallbackFcn(app, @VisOptionsDropDownValueChanged, true);
            app.VisOptionsDropDown.FontName = 'SansSerif';
            app.VisOptionsDropDown.Position = [1 700 140 22];
            app.VisOptionsDropDown.Value = 'segmentation';

            % Create PeaksystoleEditFieldLabel
            app.PeaksystoleEditFieldLabel = uilabel(app.Maps);
            app.PeaksystoleEditFieldLabel.HorizontalAlignment = 'right';
            app.PeaksystoleEditFieldLabel.FontName = 'SansSerif';
            app.PeaksystoleEditFieldLabel.Enable = 'off';
            app.PeaksystoleEditFieldLabel.Position = [1076 698 96 22];
            app.PeaksystoleEditFieldLabel.Text = 'peak systole';

            % Create PeaksystoleEditField
            app.PeaksystoleEditField = uieditfield(app.Maps, 'text');
            app.PeaksystoleEditField.Editable = 'off';
            app.PeaksystoleEditField.FontName = 'SansSerif';
            app.PeaksystoleEditField.Enable = 'off';
            app.PeaksystoleEditField.Tooltip = {'the calculated peak systolic phase'};
            app.PeaksystoleEditField.Position = [1176 697 50 22];

            % Create CalculateMap
            app.CalculateMap = uibutton(app.Maps, 'push');
            app.CalculateMap.ButtonPushedFcn = createCallbackFcn(app, @CalculateMapPushed, true);
            app.CalculateMap.IconAlignment = 'center';
            app.CalculateMap.FontName = 'SansSerif';
            app.CalculateMap.FontSize = 13;
            app.CalculateMap.Enable = 'off';
            app.CalculateMap.Tooltip = {'calculate WSS'};
            app.CalculateMap.Position = [1076 654 150 28];
            app.CalculateMap.Text = '(Re)Calculate Map';

            % Create VisOptions
            app.VisOptions = uibutton(app.Maps, 'push');
            app.VisOptions.ButtonPushedFcn = createCallbackFcn(app, @VisOptionsButtonPushed, true);
            app.VisOptions.IconAlignment = 'center';
            app.VisOptions.FontName = 'SansSerif';
            app.VisOptions.FontSize = 13;
            app.VisOptions.Enable = 'off';
            app.VisOptions.Tooltip = {'open dialog for visualization settings'};
            app.VisOptions.Position = [1076 570 150 28];
            app.VisOptions.Text = 'Visualization options';

            % Create SaveAnimation
            app.SaveAnimation = uibutton(app.Maps, 'push');
            app.SaveAnimation.ButtonPushedFcn = createCallbackFcn(app, @SaveAnimationButtonPushed, true);
            app.SaveAnimation.IconAlignment = 'center';
            app.SaveAnimation.FontName = 'SansSerif';
            app.SaveAnimation.FontSize = 13;
            app.SaveAnimation.Enable = 'off';
            app.SaveAnimation.Tooltip = {'save animation of plots over time'};
            app.SaveAnimation.Position = [1076 528 150 28];
            app.SaveAnimation.Text = 'Save animation';

            % Create SaveRotatedAnimation
            app.SaveRotatedAnimation = uibutton(app.Maps, 'push');
            app.SaveRotatedAnimation.ButtonPushedFcn = createCallbackFcn(app, @SaveRotatedAnimationButtonPushed, true);
            app.SaveRotatedAnimation.IconAlignment = 'center';
            app.SaveRotatedAnimation.FontName = 'SansSerif';
            app.SaveRotatedAnimation.FontSize = 13;
            app.SaveRotatedAnimation.Enable = 'off';
            app.SaveRotatedAnimation.Tooltip = {'save animation of plots over time'};
            app.SaveRotatedAnimation.Position = [1076 486 150 28];
            app.SaveRotatedAnimation.Text = 'Save rotated animation';

            % Create PlayButton
            app.PlayButton = uibutton(app.Maps, 'push');
            app.PlayButton.ButtonPushedFcn = createCallbackFcn(app, @PlayButtonPushed, true);
            app.PlayButton.Interruptible = 'on';
            app.PlayButton.IconAlignment = 'center';
            app.PlayButton.FontName = 'SansSerif';
            app.PlayButton.FontSize = 13;
            app.PlayButton.Enable = 'off';
            app.PlayButton.Tooltip = {'play / pause the time frames'; 'shortcut: space bar'; 'if the viewers cannot keep up, frames are skipped'};
            app.PlayButton.Position = [1076 612 80 28];
            app.PlayButton.Text = 'Play';

            % Create PlayFPSSpinner
            app.PlayFPSSpinner = uispinner(app.Maps);
            app.PlayFPSSpinner.Limits = [1 10];
            app.PlayFPSSpinner.RoundFractionalValues = 'on';
            app.PlayFPSSpinner.ValueDisplayFormat = '%d fps';
            app.PlayFPSSpinner.FontName = 'SansSerif';
            app.PlayFPSSpinner.FontSize = 13;
            app.PlayFPSSpinner.Enable = 'off';
            app.PlayFPSSpinner.Tooltip = {'playback speed in time frames per second'; 'MATLAB cannot redraw 3D scenes much faster;'; 'frames are skipped if it cannot keep up'};
            app.PlayFPSSpinner.Position = [1160 615 66 22];
            app.PlayFPSSpinner.Value = 5;

            % Create MapROIanalysis
            app.MapROIanalysis = uibutton(app.Maps, 'push');
            app.MapROIanalysis.ButtonPushedFcn = createCallbackFcn(app, @MapROIanalysisPushed, true);
            app.MapROIanalysis.IconAlignment = 'center';
            app.MapROIanalysis.FontName = 'SansSerif';
            app.MapROIanalysis.FontSize = 13;
            app.MapROIanalysis.Enable = 'off';
            app.MapROIanalysis.Tooltip = {'draw ROI in map and save results'};
            app.MapROIanalysis.Position = [1076 402 150 28];
            app.MapROIanalysis.Text = 'Map ROI analysis';

            % Create MapVolumetricanalysis
            app.MapVolumetricanalysis = uibutton(app.Maps, 'push');
            app.MapVolumetricanalysis.ButtonPushedFcn = createCallbackFcn(app, @MapVolumetricanalysisPushed, true);
            app.MapVolumetricanalysis.IconAlignment = 'center';
            app.MapVolumetricanalysis.FontName = 'SansSerif';
            app.MapVolumetricanalysis.FontSize = 13;
            app.MapVolumetricanalysis.Enable = 'off';
            app.MapVolumetricanalysis.Tooltip = {'draw ROI in map and save results'};
            app.MapVolumetricanalysis.Position = [1076 360 150 28];
            app.MapVolumetricanalysis.Text = 'Map volume analysis';

            % Create ResetRotation_2
            app.ResetRotation_2 = uibutton(app.Maps, 'push');
            app.ResetRotation_2.ButtonPushedFcn = createCallbackFcn(app, @ResetRotation_2ButtonPushed, true);
            app.ResetRotation_2.IconAlignment = 'center';
            app.ResetRotation_2.FontName = 'SansSerif';
            app.ResetRotation_2.FontSize = 13;
            app.ResetRotation_2.Tooltip = {'Reset view (rotation and zoom)'; 'drag the 3D view to rotate, scroll to zoom, middle-button drag to pan'; 'shortcut ''r'''};
            app.ResetRotation_2.Position = [1076 11 150 28];
            app.ResetRotation_2.Text = 'Reset view';

            % Create MapType
            app.MapType = uidropdown(app.Maps);
            app.MapType.Items = {'None', 'wall shear stress', 'peak velocity', 'mean velocity', 'kinetic energy', 'energy loss', 'vorticity'};
            app.MapType.ValueChangedFcn = createCallbackFcn(app, @MapTypeValueChanged, true);
            app.MapType.Tooltip = {'select map to view'};
            app.MapType.FontName = 'ZapfDingbats';
            app.MapType.FontSize = 14;
            app.MapType.Position = [541 700 144 22];
            app.MapType.Value = 'None';

            % Create MapTime
            app.MapTime = uidropdown(app.Maps);
            app.MapTime.Items = {'time-resolved', 'time-averaged', 'peak'};
            app.MapTime.ValueChangedFcn = createCallbackFcn(app, @MapTimeValueChanged, true);
            app.MapTime.Tooltip = {'select to visualize map over time mean/max'};
            app.MapTime.FontName = 'ZapfDingbats';
            app.MapTime.FontSize = 14;
            app.MapTime.Position = [929 700 144 22];
            app.MapTime.Value = 'time-resolved';

            % Create flipvx
            app.flipvx = uicheckbox(app.Maps);
            app.flipvx.ValueChangedFcn = createCallbackFcn(app, @flipvxValueChanged, true);
            app.flipvx.Tooltip = {'flip velocity X direction (if vectors look wrong)'};
            app.flipvx.Text = 'Flip vx';
            app.flipvx.FontName = 'SansSerif';
            app.flipvx.FontSize = 14;
            app.flipvx.Position = [1076 270 100 22];

            % Create flipvy
            app.flipvy = uicheckbox(app.Maps);
            app.flipvy.ValueChangedFcn = createCallbackFcn(app, @flipvyValueChanged, true);
            app.flipvy.Tooltip = {'flip velocity Y direction (if vectors look wrong)'};
            app.flipvy.Text = 'Flip vy';
            app.flipvy.FontName = 'SansSerif';
            app.flipvy.FontSize = 14;
            app.flipvy.Position = [1076 248 100 22];

            % Create flipvz
            app.flipvz = uicheckbox(app.Maps);
            app.flipvz.ValueChangedFcn = createCallbackFcn(app, @flipvzValueChanged, true);
            app.flipvz.Tooltip = {'flip velocity Z direction (if vectors look wrong)'};
            app.flipvz.Text = 'Flip vz';
            app.flipvz.FontName = 'SansSerif';
            app.flipvz.FontSize = 14;
            app.flipvz.Position = [1076 226 100 22];

            % Create QuickviewPanel
            app.QuickviewPanel = uipanel(app.Maps);
            app.QuickviewPanel.BorderType = 'none';
            app.QuickviewPanel.TitlePosition = 'centertop';
            app.QuickviewPanel.Title = 'Quick view';
            app.QuickviewPanel.BackgroundColor = [1 1 1];
            app.QuickviewPanel.FontName = 'SansSerif';
            app.QuickviewPanel.FontSize = 14;
            app.QuickviewPanel.Position = [1076 70 150 145];

            % Create AxialButton
            app.AxialButton = uibutton(app.QuickviewPanel, 'push');
            app.AxialButton.ButtonPushedFcn = createCallbackFcn(app, @AxialButtonPushed, true);
            app.AxialButton.IconAlignment = 'center';
            app.AxialButton.FontName = 'SansSerif';
            app.AxialButton.Position = [25 80 100 28];
            app.AxialButton.Text = 'Axial';

            % Create SagittalButton
            app.SagittalButton = uibutton(app.QuickviewPanel, 'push');
            app.SagittalButton.ButtonPushedFcn = createCallbackFcn(app, @SagittalButtonPushed, true);
            app.SagittalButton.IconAlignment = 'center';
            app.SagittalButton.FontName = 'SansSerif';
            app.SagittalButton.Position = [25 44 100 28];
            app.SagittalButton.Text = 'Sagittal';

            % Create CoronalButton
            app.CoronalButton = uibutton(app.QuickviewPanel, 'push');
            app.CoronalButton.ButtonPushedFcn = createCallbackFcn(app, @CoronalButtonPushed, true);
            app.CoronalButton.IconAlignment = 'center';
            app.CoronalButton.FontName = 'SansSerif';
            app.CoronalButton.Position = [25 8 100 28];
            app.CoronalButton.Text = 'Coronal';

            % Create FlowandPulseWaveVelocityTab
            app.FlowandPulseWaveVelocityTab = uitab(app.TabGroup);
            app.FlowandPulseWaveVelocityTab.Title = 'Flow and Pulse Wave Velocity';
            app.FlowandPulseWaveVelocityTab.BackgroundColor = [1 1 1];

            % Create PlanewidthmmLabel
            app.PlanewidthmmLabel = uilabel(app.FlowandPulseWaveVelocityTab);
            app.PlanewidthmmLabel.HorizontalAlignment = 'right';
            app.PlanewidthmmLabel.FontName = 'SansSerif';
            app.PlanewidthmmLabel.FontSize = 18;
            app.PlanewidthmmLabel.Position = [935 697 151 22];
            app.PlanewidthmmLabel.Text = 'Plane width (mm): ';

            % Create PlaneWidth
            app.PlaneWidth = uieditfield(app.FlowandPulseWaveVelocityTab, 'text');
            app.PlaneWidth.FontName = 'SansSerif';
            app.PlaneWidth.FontSize = 16;
            app.PlaneWidth.Tooltip = {'Width for flow contour planes'; '(between 5 and 100 mm)'};
            app.PlaneWidth.Position = [1090 697 48 23];
            app.PlaneWidth.Value = '50';

            % Create WaveformsDisplay
            app.WaveformsDisplay = uiaxes(app.FlowandPulseWaveVelocityTab);
            xlabel(app.WaveformsDisplay, 'Cardiac time (ms)')
            ylabel(app.WaveformsDisplay, 'flow (mL/s)')
            app.WaveformsDisplay.FontName = 'SansSerif';
            app.WaveformsDisplay.FontSize = 14;
            app.WaveformsDisplay.Position = [550 269 632 232];

            % Create PWVCalcDisplay
            app.PWVCalcDisplay = uiaxes(app.FlowandPulseWaveVelocityTab);
            xlabel(app.PWVCalcDisplay, 'delay (ms)')
            ylabel(app.PWVCalcDisplay, 'distance (mm)')
            app.PWVCalcDisplay.FontName = 'SansSerif';
            app.PWVCalcDisplay.FontSize = 14;
            app.PWVCalcDisplay.Position = [560 25 370 190];

            % Create SegmentationAndCenterline
            app.SegmentationAndCenterline = uipanel(app.FlowandPulseWaveVelocityTab);
            app.SegmentationAndCenterline.BorderType = 'none';
            app.SegmentationAndCenterline.TitlePosition = 'centertop';
            app.SegmentationAndCenterline.Title = '3D View';
            app.SegmentationAndCenterline.BackgroundColor = [1 1 1];
            app.SegmentationAndCenterline.FontName = 'SansSerif';
            app.SegmentationAndCenterline.FontWeight = 'bold';
            app.SegmentationAndCenterline.FontSize = 16;
            app.SegmentationAndCenterline.Position = [1 18 535 702];

            % Create View3D_2
            app.View3D_2 = uiaxes(app.SegmentationAndCenterline);
            app.View3D_2.XColor = 'none';
            app.View3D_2.XTick = [];
            app.View3D_2.YColor = 'none';
            app.View3D_2.YTick = [];
            app.View3D_2.Position = [1 0 535 669];
            app.View3D_2.ButtonDownFcn = createCallbackFcn(app, @View3D_2ButtonDown, true);
            app.View3D_2.PickableParts = 'all';     % 'axis off' makes the axes invisible, and invisible axes ignore clicks otherwise

            % Create ResetFlowRotationButton
            app.ResetFlowRotationButton = uibutton(app.SegmentationAndCenterline, 'push');
            app.ResetFlowRotationButton.ButtonPushedFcn = createCallbackFcn(app, @ResetFlowRotationButtonPushed, true);
            app.ResetFlowRotationButton.FontName = 'SansSerif';
            app.ResetFlowRotationButton.FontSize = 12;
            app.ResetFlowRotationButton.Tooltip = {'Reset view (rotation and zoom)'; 'drag the 3D view to rotate, scroll to zoom, middle-button drag to pan'; 'shortcut ''r'''};
            app.ResetFlowRotationButton.Position = [2 5 92 28];
            app.ResetFlowRotationButton.Text = 'Reset view';

            % Create UpdatePlaneButton (shown once a centerline point has been clicked)
            app.UpdatePlaneButton = uibutton(app.SegmentationAndCenterline, 'push');
            app.UpdatePlaneButton.ButtonPushedFcn = createCallbackFcn(app, @UpdatePlaneButtonPushed, true);
            app.UpdatePlaneButton.FontName = 'SansSerif';
            app.UpdatePlaneButton.FontSize = 14;
            app.UpdatePlaneButton.Tooltip = {'Adjust the plane orientation and contour at the inspected point'};
            app.UpdatePlaneButton.Position = [366 636 160 30];
            app.UpdatePlaneButton.Text = 'Update plane/contour';
            app.UpdatePlaneButton.Visible = 'off';

            % Create ViewCurrentVectorsCheckBox (shown once a centerline point has been clicked)
            app.ViewCurrentVectorsCheckBox = uicheckbox(app.SegmentationAndCenterline);
            app.ViewCurrentVectorsCheckBox.ValueChangedFcn = createCallbackFcn(app, @ViewCurrentVectorsCheckBoxValueChanged, true);
            app.ViewCurrentVectorsCheckBox.Text = 'view current vectors';
            app.ViewCurrentVectorsCheckBox.FontName = 'SansSerif';
            app.ViewCurrentVectorsCheckBox.FontSize = 13;
            app.ViewCurrentVectorsCheckBox.Tooltip = {'Show the velocity vectors on the contour of the inspected point (frame of peak flow through the contour)'; 'Use it while rotating the plane: the vectors should be perpendicular to the plane'; 'Spacing and length follow the vis options dialog (subsample, quiver cutoff values)'};
            app.ViewCurrentVectorsCheckBox.Position = [8 640 160 22];
            app.ViewCurrentVectorsCheckBox.Value = false;
            app.ViewCurrentVectorsCheckBox.Visible = 'off';

            % Create Reset3DviewButton
            app.Reset3DviewButton = uibutton(app.SegmentationAndCenterline, 'push');
            app.Reset3DviewButton.ButtonPushedFcn = createCallbackFcn(app, @Reset3DviewButtonPushed, true);
            app.Reset3DviewButton.FontName = 'SansSerif';
            app.Reset3DviewButton.FontSize = 14;
            app.Reset3DviewButton.Tooltip = {'Reset 3D view with overlaid branch number(s) '};
            app.Reset3DviewButton.Position = [418 4 108 29];
            app.Reset3DviewButton.Text = 'Reset 3D view';

            % Create ShowCenterlineCheckBox
            app.ShowCenterlineCheckBox = uicheckbox(app.SegmentationAndCenterline);
            app.ShowCenterlineCheckBox.ValueChangedFcn = createCallbackFcn(app, @ShowCenterlineCheckBoxValueChanged, true);
            app.ShowCenterlineCheckBox.Text = 'show centerline';
            app.ShowCenterlineCheckBox.FontName = 'SansSerif';
            app.ShowCenterlineCheckBox.FontSize = 14;
            app.ShowCenterlineCheckBox.Tooltip = {'Show / hide the centerline coloured by the parameter (with its point numbers, colorbar and the marker of the inspected point)'; 'Unchecked: clean view of the vessel surface and the saved vessels (Vessels... list)'};
            app.ShowCenterlineCheckBox.Value = true;
            app.ShowCenterlineCheckBox.Position = [243 7 140 22];

            % Create DisplayDistanceCheckbox
            app.DisplayDistanceCheckbox = uicheckbox(app.SegmentationAndCenterline);
            app.DisplayDistanceCheckbox.ValueChangedFcn = createCallbackFcn(app, @DisplayDistanceCheckboxValueChanged, true);
            app.DisplayDistanceCheckbox.Tooltip = {'Display distance on 3D view and turn on distance-based PWV point selection'};
            app.DisplayDistanceCheckbox.Text = 'Display distance';
            app.DisplayDistanceCheckbox.FontName = 'SansSerif';
            app.DisplayDistanceCheckbox.FontSize = 14;
            app.DisplayDistanceCheckbox.Position = [95 7 124 22];

            % Create ParameterLabel
            app.ParameterLabel = uilabel(app.SegmentationAndCenterline);
            app.ParameterLabel.HorizontalAlignment = 'right';
            app.ParameterLabel.FontName = 'SansSerif';
            app.ParameterLabel.FontSize = 14;
            app.ParameterLabel.Visible = 'off';
            app.ParameterLabel.Position = [52 37 86 22];
            app.ParameterLabel.Text = 'Parameter:';

            % Create ParameterDropDown
            app.ParameterDropDown = uidropdown(app.SegmentationAndCenterline);
            app.ParameterDropDown.Items = {'total flow', 'peak flow', 'mean velocity', 'peak velocity'};
            app.ParameterDropDown.ValueChangedFcn = createCallbackFcn(app, @ParameterDropDownValueChanged, true);
            app.ParameterDropDown.Enable = 'off';
            app.ParameterDropDown.Visible = 'off';
            app.ParameterDropDown.FontName = 'SansSerif';
            app.ParameterDropDown.FontSize = 14;
            app.ParameterDropDown.Position = [140 37 118 22];
            app.ParameterDropDown.Value = 'total flow';

            % Create VesselLabel
            app.VesselLabel = uilabel(app.SegmentationAndCenterline);
            app.VesselLabel.HorizontalAlignment = 'right';
            app.VesselLabel.FontName = 'SansSerif';
            app.VesselLabel.FontSize = 14;
            app.VesselLabel.Visible = 'off';
            app.VesselLabel.Position = [261 37 70 22];
            app.VesselLabel.Text = 'Vessel:';

            % Create VesselDropDown
            app.VesselDropDown = uidropdown(app.SegmentationAndCenterline);
            app.VesselDropDown.Items = {'(select vessel)'};
            app.VesselDropDown.ValueChangedFcn = createCallbackFcn(app, @VesselDropDownValueChanged, true);
            app.VesselDropDown.Enable = 'off';
            app.VesselDropDown.Visible = 'off';
            app.VesselDropDown.FontName = 'SansSerif';
            app.VesselDropDown.FontSize = 14;
            app.VesselDropDown.Tooltip = 'Vessels saved from the contour dialog (Save as vessel): jump to that centerline point';
            app.VesselDropDown.Position = [333 37 100 22];
            app.VesselDropDown.Value = '(select vessel)';

            % Create VesselsButton (list of the saved vessels: show several at once, export)
            app.VesselsButton = uibutton(app.SegmentationAndCenterline, 'push');
            app.VesselsButton.ButtonPushedFcn = createCallbackFcn(app, @VesselsButtonPushed, true);
            app.VesselsButton.FontName = 'SansSerif';
            app.VesselsButton.FontSize = 13;
            app.VesselsButton.Enable = 'off';
            app.VesselsButton.Visible = 'off';
            app.VesselsButton.Tooltip = {'List of the saved vessels: show several at once (3D view and waveforms), go to one, export to Excel'};
            app.VesselsButton.Position = [437 37 78 22];
            app.VesselsButton.Text = 'Vessels...';

            % Create BranchNumberTitle
            app.BranchNumberTitle = uilabel(app.FlowandPulseWaveVelocityTab);
            app.BranchNumberTitle.HorizontalAlignment = 'right';
            app.BranchNumberTitle.FontName = 'SansSerif';
            app.BranchNumberTitle.FontSize = 18;
            app.BranchNumberTitle.FontWeight = 'bold';
            app.BranchNumberTitle.Position = [617 696 209 22];
            app.BranchNumberTitle.Text = 'Set branches for vessel';

            % Create CheckcenterlinecalculateflowButton
            app.CheckcenterlinecalculateflowButton = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.CheckcenterlinecalculateflowButton.ButtonPushedFcn = createCallbackFcn(app, @CheckcenterlinecalculateflowButtonPushed, true);
            app.CheckcenterlinecalculateflowButton.FontName = 'SansSerif';
            app.CheckcenterlinecalculateflowButton.FontSize = 18;
            app.CheckcenterlinecalculateflowButton.Tooltip = {'for selected branches, calculate all flows'};
            app.CheckcenterlinecalculateflowButton.Position = [860 590 271 29];
            app.CheckcenterlinecalculateflowButton.Text = 'Check centerline, calculate flow';

            % Create PWVPointsTitle
            app.PWVPointsTitle = uilabel(app.FlowandPulseWaveVelocityTab);
            app.PWVPointsTitle.HorizontalAlignment = 'right';
            app.PWVPointsTitle.FontName = 'SansSerif';
            app.PWVPointsTitle.FontSize = 18;
            app.PWVPointsTitle.FontWeight = 'bold';
            app.PWVPointsTitle.Position = [900 556 264 22];
            app.PWVPointsTitle.Text = 'Set PWV measurement points';

            % Create PWVPointsLabel
            app.PWVPointsLabel = uilabel(app.FlowandPulseWaveVelocityTab);
            app.PWVPointsLabel.HorizontalAlignment = 'right';
            app.PWVPointsLabel.FontName = 'SansSerif';
            app.PWVPointsLabel.FontSize = 18;
            app.PWVPointsLabel.Position = [840 522 200 22];
            app.PWVPointsLabel.Text = 'PWV points: ';

            % Create PWVPoints
            app.PWVPoints = uieditfield(app.FlowandPulseWaveVelocityTab, 'text');
            app.PWVPoints.FontName = 'SansSerif';
            app.PWVPoints.FontSize = 16;
            app.PWVPoints.Tooltip = {'Centerline point labels used for PWV calculation. '};
            app.PWVPoints.Position = [1044 522 106 23];

            % Create PlotWaveformsButton
            app.PlotWaveformsButton = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.PlotWaveformsButton.ButtonPushedFcn = createCallbackFcn(app, @PlotWaveformsButtonPushed, true);
            app.PlotWaveformsButton.FontName = 'SansSerif';
            app.PlotWaveformsButton.FontSize = 18;
            app.PlotWaveformsButton.Tooltip = {'view waveforms for currently selected points'};
            app.PlotWaveformsButton.Position = [619 522 216 29];
            app.PlotWaveformsButton.Text = 'Examine flow waveforms';

            % Create CalculatePWV
            app.CalculatePWV = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.CalculatePWV.ButtonPushedFcn = createCallbackFcn(app, @CalculatePWVButtonPushed, true);
            app.CalculatePWV.FontSize = 18;
            app.CalculatePWV.Tooltip = {'(re-)calculate PWV for currently selected points'};
            app.CalculatePWV.Position = [742 216 137 29];
            app.CalculatePWV.Text = 'Calculate PWV';

            % Create PWVType
            app.PWVType = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.PWVType.Items = {'Cross-correlation', 'Wavelet', 'Maximum likelihood', 'Jarvis XCorr'};
            app.PWVType.FontName = 'ZapfDingbats';
            app.PWVType.FontSize = 14;
            app.PWVType.Position = [560 219 174 22];
            app.PWVType.Value = 'Wavelet';
            app.PWVType.ValueChangedFcn = createCallbackFcn(app, @PWVTypeValueChanged, true);

            % Create PWVDisplayTitle
            app.PWVDisplayTitle = uilabel(app.FlowandPulseWaveVelocityTab);
            app.PWVDisplayTitle.HorizontalAlignment = 'right';
            app.PWVDisplayTitle.FontName = 'SansSerif';
            app.PWVDisplayTitle.FontSize = 18;
            app.PWVDisplayTitle.FontWeight = 'bold';
            app.PWVDisplayTitle.Position = [992 212 192 22];
            app.PWVDisplayTitle.Text = 'Calculated PWV (m/s)';

            % Create PWVDisplay
            app.PWVDisplay = uieditfield(app.FlowandPulseWaveVelocityTab, 'text');
            app.PWVDisplay.Editable = 'off';
            app.PWVDisplay.HorizontalAlignment = 'center';
            app.PWVDisplay.FontName = 'ZapfDingbats';
            app.PWVDisplay.FontSize = 18;
            app.PWVDisplay.Tooltip = {''};
            app.PWVDisplay.Position = [1048 178 80 26];

            % Create SavingTitle
            app.SavingTitle = uilabel(app.FlowandPulseWaveVelocityTab);
            app.SavingTitle.HorizontalAlignment = 'right';
            app.SavingTitle.FontName = 'SansSerif';
            app.SavingTitle.FontSize = 18;
            app.SavingTitle.FontWeight = 'bold';
            app.SavingTitle.Position = [1048 97 65 22];
            app.SavingTitle.Text = 'Saving';

            % Create SaveResultsCallback
            app.SaveResultsCallback = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.SaveResultsCallback.ButtonPushedFcn = createCallbackFcn(app, @SaveResultsCallbackButtonPushed, true);
            app.SaveResultsCallback.FontName = 'SansSerif';
            app.SaveResultsCallback.FontSize = 18;
            app.SaveResultsCallback.Position = [1031 25 100 29];
            app.SaveResultsCallback.Text = 'Save';

            % Create SaveName
            app.SaveName = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.SaveName.Items = {'Global PWV', 'Ascending Aorta', 'Descending Aorta', 'Left Carotid', 'Right Carotid'};
            app.SaveName.FontName = 'SansSerif';
            app.SaveName.FontSize = 10;
            app.SaveName.Position = [1011 66 140 22];
            app.SaveName.Value = 'Global PWV';

            % Create FlipBranch1
            app.FlipBranch1 = uicheckbox(app.FlowandPulseWaveVelocityTab);
            app.FlipBranch1.Tooltip = {''};
            app.FlipBranch1.Text = 'Flip branch';
            app.FlipBranch1.FontName = 'SansSerif';
            app.FlipBranch1.FontSize = 14;
            app.FlipBranch1.Position = [765 664 91 22];

            % Create BranchDropDownLabel
            app.BranchDropDownLabel = uilabel(app.FlowandPulseWaveVelocityTab);
            app.BranchDropDownLabel.HorizontalAlignment = 'right';
            app.BranchDropDownLabel.FontName = 'SansSerif';
            app.BranchDropDownLabel.FontSize = 16;
            app.BranchDropDownLabel.Tooltip = {''};
            app.BranchDropDownLabel.Position = [617 664 70 22];
            app.BranchDropDownLabel.Text = 'Branch 1';

            % Create BranchDropDown
            app.BranchDropDown = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.BranchDropDown.Items = {'1'};
            app.BranchDropDown.Tooltip = {''};
            app.BranchDropDown.FontName = 'SansSerif';
            app.BranchDropDown.FontSize = 16;
            app.BranchDropDown.Position = [697 664 51 22];
            app.BranchDropDown.Value = '1';

            % Create deleteBranch2
            app.deleteBranch2 = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.deleteBranch2.ButtonPushedFcn = createCallbackFcn(app, @deleteBranch2ButtonPushed, true);
            app.deleteBranch2.VerticalAlignment = 'bottom';
            app.deleteBranch2.BackgroundColor = [1 1 1];
            app.deleteBranch2.FontName = 'ZapfDingbats';
            app.deleteBranch2.FontSize = 16;
            app.deleteBranch2.FontWeight = 'bold';
            app.deleteBranch2.FontColor = [1 0 0];
            app.deleteBranch2.Visible = 'off';
            app.deleteBranch2.Tooltip = {'remove this branch from list'};
            app.deleteBranch2.Position = [586 632 25 25];
            app.deleteBranch2.Text = 'X';

            % Create FlipBranch1_2
            app.FlipBranch1_2 = uicheckbox(app.FlowandPulseWaveVelocityTab);
            app.FlipBranch1_2.Visible = 'off';
            app.FlipBranch1_2.Tooltip = {''};
            app.FlipBranch1_2.Text = 'Flip branch';
            app.FlipBranch1_2.FontName = 'SansSerif';
            app.FlipBranch1_2.FontSize = 14;
            app.FlipBranch1_2.Position = [765 633 91 22];

            % Create Branch2Label
            app.Branch2Label = uilabel(app.FlowandPulseWaveVelocityTab);
            app.Branch2Label.HorizontalAlignment = 'right';
            app.Branch2Label.FontName = 'SansSerif';
            app.Branch2Label.FontSize = 16;
            app.Branch2Label.Visible = 'off';
            app.Branch2Label.Tooltip = {''};
            app.Branch2Label.Position = [617 633 70 22];
            app.Branch2Label.Text = 'Branch 2';

            % Create BranchDropDown_2
            app.BranchDropDown_2 = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.BranchDropDown_2.Items = {'1'};
            app.BranchDropDown_2.Visible = 'off';
            app.BranchDropDown_2.Tooltip = {''};
            app.BranchDropDown_2.FontName = 'SansSerif';
            app.BranchDropDown_2.FontSize = 16;
            app.BranchDropDown_2.Position = [697 633 51 22];
            app.BranchDropDown_2.Value = '1';

            % Create AddbranchButton
            app.AddbranchButton = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.AddbranchButton.ButtonPushedFcn = createCallbackFcn(app, @AddbranchButtonPushed, true);
            app.AddbranchButton.FontName = 'SansSerif';
            app.AddbranchButton.FontSize = 14;
            app.AddbranchButton.Tooltip = {'Push to concatenate multiple branches (up to 4)'};
            app.AddbranchButton.Position = [844 696 90 24];
            app.AddbranchButton.Text = 'Add branch';

            % Create deleteBranch3
            app.deleteBranch3 = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.deleteBranch3.ButtonPushedFcn = createCallbackFcn(app, @deleteBranch3ButtonPushed, true);
            app.deleteBranch3.VerticalAlignment = 'bottom';
            app.deleteBranch3.BackgroundColor = [1 1 1];
            app.deleteBranch3.FontName = 'ZapfDingbats';
            app.deleteBranch3.FontSize = 16;
            app.deleteBranch3.FontWeight = 'bold';
            app.deleteBranch3.FontColor = [1 0 0];
            app.deleteBranch3.Visible = 'off';
            app.deleteBranch3.Tooltip = {'remove this branch from list'};
            app.deleteBranch3.Position = [586 600 25 25];
            app.deleteBranch3.Text = 'X';

            % Create FlipBranch1_3
            app.FlipBranch1_3 = uicheckbox(app.FlowandPulseWaveVelocityTab);
            app.FlipBranch1_3.Visible = 'off';
            app.FlipBranch1_3.Tooltip = {''};
            app.FlipBranch1_3.Text = 'Flip branch';
            app.FlipBranch1_3.FontName = 'SansSerif';
            app.FlipBranch1_3.FontSize = 14;
            app.FlipBranch1_3.Position = [765 601 91 22];

            % Create Branch3Label
            app.Branch3Label = uilabel(app.FlowandPulseWaveVelocityTab);
            app.Branch3Label.HorizontalAlignment = 'right';
            app.Branch3Label.FontName = 'SansSerif';
            app.Branch3Label.FontSize = 16;
            app.Branch3Label.Visible = 'off';
            app.Branch3Label.Tooltip = {''};
            app.Branch3Label.Position = [617 601 70 22];
            app.Branch3Label.Text = 'Branch 3';

            % Create BranchDropDown_3
            app.BranchDropDown_3 = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.BranchDropDown_3.Items = {'1'};
            app.BranchDropDown_3.Visible = 'off';
            app.BranchDropDown_3.Tooltip = {''};
            app.BranchDropDown_3.FontName = 'SansSerif';
            app.BranchDropDown_3.FontSize = 16;
            app.BranchDropDown_3.Position = [697 601 51 22];
            app.BranchDropDown_3.Value = '1';

            % Create FlipBranch1_4
            app.FlipBranch1_4 = uicheckbox(app.FlowandPulseWaveVelocityTab);
            app.FlipBranch1_4.Visible = 'off';
            app.FlipBranch1_4.Tooltip = {''};
            app.FlipBranch1_4.Text = 'Flip branch';
            app.FlipBranch1_4.FontName = 'SansSerif';
            app.FlipBranch1_4.FontSize = 14;
            app.FlipBranch1_4.Position = [765 570 91 22];

            % Create Branch4Label
            app.Branch4Label = uilabel(app.FlowandPulseWaveVelocityTab);
            app.Branch4Label.HorizontalAlignment = 'right';
            app.Branch4Label.FontName = 'SansSerif';
            app.Branch4Label.FontSize = 16;
            app.Branch4Label.Visible = 'off';
            app.Branch4Label.Tooltip = {''};
            app.Branch4Label.Position = [617 570 70 22];
            app.Branch4Label.Text = 'Branch 4';

            % Create BranchDropDown_4
            app.BranchDropDown_4 = uidropdown(app.FlowandPulseWaveVelocityTab);
            app.BranchDropDown_4.Items = {'1'};
            app.BranchDropDown_4.Visible = 'off';
            app.BranchDropDown_4.Tooltip = {''};
            app.BranchDropDown_4.FontName = 'SansSerif';
            app.BranchDropDown_4.FontSize = 16;
            app.BranchDropDown_4.Position = [697 570 51 22];
            app.BranchDropDown_4.Value = '1';

            % Create deleteBranch4
            app.deleteBranch4 = uibutton(app.FlowandPulseWaveVelocityTab, 'push');
            app.deleteBranch4.ButtonPushedFcn = createCallbackFcn(app, @deleteBranch4ButtonPushed, true);
            app.deleteBranch4.VerticalAlignment = 'bottom';
            app.deleteBranch4.BackgroundColor = [1 1 1];
            app.deleteBranch4.FontName = 'ZapfDingbats';
            app.deleteBranch4.FontSize = 16;
            app.deleteBranch4.FontWeight = 'bold';
            app.deleteBranch4.FontColor = [1 0 0];
            app.deleteBranch4.Visible = 'off';
            app.deleteBranch4.Tooltip = {'remove this branch from list'};
            app.deleteBranch4.Position = [586 569 25 25];
            app.deleteBranch4.Text = 'X';

            % Create PWVDisplayTitle_2
            app.PWVDisplayTitle_2 = uilabel(app.FlowandPulseWaveVelocityTab);
            app.PWVDisplayTitle_2.HorizontalAlignment = 'center';
            app.PWVDisplayTitle_2.FontName = 'SansSerif';
            app.PWVDisplayTitle_2.FontSize = 14;
            app.PWVDisplayTitle_2.FontWeight = 'bold';
            app.PWVDisplayTitle_2.Position = [1062 152 53 22];
            app.PWVDisplayTitle_2.Text = ['R' char(178)];

            % Create R2Display
            app.R2Display = uieditfield(app.FlowandPulseWaveVelocityTab, 'text');
            app.R2Display.Editable = 'off';
            app.R2Display.HorizontalAlignment = 'center';
            app.R2Display.FontName = 'ZapfDingbats';
            app.R2Display.FontSize = 18;
            app.R2Display.Tooltip = {''};
            app.R2Display.Position = [1048 126 80 26];

            % Create findBestFit_checkbox
            app.findBestFit_checkbox = uicheckbox(app.FlowandPulseWaveVelocityTab);
            app.findBestFit_checkbox.Tooltip = {'If checked, multiple PWV are performed and the one with best R2 is reported to user. Only for Wavelet and Cross-correlation'};
            app.findBestFit_checkbox.Text = 'Find best fit';
            app.findBestFit_checkbox.FontSize = 14;
            app.findBestFit_checkbox.Position = [890 218 94 22];

            % Create ResetWorkSpace
            app.ManageWorkspace = uitab(app.TabGroup);
            app.ManageWorkspace.Title = 'Manage Workspace';

            % Create CleardataandrestartanalysisButton
            app.ClearAppAndRestartButton = uibutton(app.ManageWorkspace, 'push');
            app.ClearAppAndRestartButton.ButtonPushedFcn = createCallbackFcn(app, @ClearAppAndRestartButtonPushed, true);
            app.ClearAppAndRestartButton.FontName = 'SansSerif';
            app.ClearAppAndRestartButton.Position = [101 550 178 22];
            app.ClearAppAndRestartButton.Text = 'Clear app and restart';
            app.ClearAppAndRestartButton.Tooltip = 'Clear all data and restart analysis';

            % Create RestoreAppStateButton
            app.RestoreAppStateButton = uibutton(app.ManageWorkspace, 'push');
            app.RestoreAppStateButton.ButtonPushedFcn = createCallbackFcn(app, @RestoreAppStateButtonPushed, true);
            app.RestoreAppStateButton.FontName = 'SansSerif';
            app.RestoreAppStateButton.Position = [101 588 178 22];
            app.RestoreAppStateButton.Text = 'Restore app state';
            app.RestoreAppStateButton.Tooltip = 'Restore app to a previously saved state';

            % Create SaveAppStateButton
            app.SaveAppStateButton = uibutton(app.ManageWorkspace, 'push');
            app.SaveAppStateButton.ButtonPushedFcn = createCallbackFcn(app, @SaveAppStateButtonPushed, true);
            app.SaveAppStateButton.FontName = 'SansSerif';
            app.SaveAppStateButton.Position = [101 626 178 22];
            app.SaveAppStateButton.Text = 'Save app state';
            app.SaveAppStateButton.Tooltip = 'Save app state and all data for later loading';

            % Show the figure after all components are created
            app.FlowProcessingUIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = FlowProcessing

            runningApp = getRunningApp(app);

            % Check for running singleton app
            if isempty(runningApp)

                % Create UIFigure and components
                createComponents(app)

                % Register the app with App Designer
                registerApp(app, app.FlowProcessingUIFigure)

                % Execute the startup function
                runStartupFcn(app, @startupFcn)
            else

                % Focus the running singleton app
                figure(runningApp.FlowProcessingUIFigure)

                app = runningApp;
            end

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.FlowProcessingUIFigure)
        end
    end
end