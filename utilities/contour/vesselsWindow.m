function ctrl = vesselsWindow(h)
% vesselsWindow  Window with the saved vessels: show several at once, go to one, export, delete
%
%   ctrl = vesselsWindow(h)
%
%   h : struct of function handles supplied by FlowProcessing
%       h.getVessels()      -> struct array of the saved vessels (name, idx, flow, show, color, ...)
%       h.setShow(k, tf)    show / hide vessel k in the 3D view and the waveform plot
%       h.setAll(tf)        show / hide all vessels
%       h.goTo(k)           go to vessel k (highlight its centerline point, or show it as saved)
%       h.remove(k)         delete vessel k from the list
%       h.exportChecked()   save the checked vessels to an Excel workbook
%
%   Table: 'Show' (check box), colour of the vessel in the 3D view and the waveform plot, name,
%   centerline point on the current centerline ('-' when the vessel is not on it), peak flow and
%   total flow. Select a row and press 'Go to vessel' to jump to it.
%
%   ctrl.refresh() : re-read the list    ctrl.close() : close    ctrl.isOpen() : true while open

sel = 0;                                 % selected row

scr = get(groot, 'ScreenSize');
fig = uifigure('Name', 'Saved vessels', 'Position', [scr(3) - 600, max(60, scr(4) - 520), 560, 400], ...
    'CloseRequestFcn', @(~,~) closeWin());
gl = uigridlayout(fig, [3 1]);
gl.RowHeight = {'1x', 34, 52};
gl.Padding = [8 8 8 8];

tbl = uitable(gl, 'ColumnName', {'Show', 'Colour', 'Name', 'Point', 'Peak flow (mL/s)', 'Total flow (mL/cycle)'}, ...
    'ColumnEditable', [true false false false false false], ...
    'ColumnWidth', {50, 55, 120, 50, 105, 130}, 'RowName', {}, ...
    'CellEditCallback', @(~, e) onEdit(e), 'CellSelectionCallback', @(~, e) onSelect(e));

g1 = uigridlayout(gl, [1 5]);  g1.Padding = [0 0 0 0];
g1.ColumnWidth = {110, 110, 100, 100, '1x'};
uibutton(g1, 'Text', 'Go to vessel', 'FontWeight', 'bold', ...
    'Tooltip', 'Select a row first: highlight that vessel in the 3D view', 'ButtonPushedFcn', @(~,~) goTo());
uibutton(g1, 'Text', 'Show all', 'ButtonPushedFcn', @(~,~) setAll(true));
uibutton(g1, 'Text', 'Hide all', 'ButtonPushedFcn', @(~,~) setAll(false));
uibutton(g1, 'Text', 'Delete', 'FontColor', [0.7 0 0], ...
    'Tooltip', 'Remove the selected vessel from the list', 'ButtonPushedFcn', @(~,~) removeSel());
uilabel(g1, 'Text', '');

g2 = uigridlayout(gl, [1 3]);  g2.Padding = [0 0 0 0];
g2.ColumnWidth = {190, 80, '1x'};
uibutton(g2, 'Text', 'Export checked to Excel...', ...
    'Tooltip', 'One sheet per checked vessel (flow, velocity and area waveforms)', ...
    'ButtonPushedFcn', @(~,~) h.exportChecked());
uibutton(g2, 'Text', 'Close', 'ButtonPushedFcn', @(~,~) closeWin());
uilabel(g2, 'Text', 'Checked vessels are shown in the 3D view and on the waveform plot, and are the sources of the vectors, streamlines and pathlines of the Maps tab (instead of the contour points)', 'FontAngle', 'italic', 'FontSize', 11, 'WordWrap', 'on');

ctrl = struct('refresh', @refresh, 'close', @closeWin, 'isOpen', @() isvalid(fig), 'fig', fig);
refresh();

    function refresh()
        if ~isvalid(fig), return, end
        vs = h.getVessels();
        n = numel(vs);
        D = cell(n, 6);
        for k = 1:n
            if isfinite(vs(k).idx), pt = sprintf('%d', vs(k).idx); else, pt = '-'; end
            D(k,:) = {logical(vs(k).show), '', vs(k).name, pt, round(max(vs(k).flow), 1), ...
                      round(sum(vs(k).flow) * dtOf(vs(k)) / 1000, 2)};
        end
        tbl.Data = D;
        removeStyle(tbl);
        for k = 1:n
            if numel(vs(k).color) == 3
                addStyle(tbl, uistyle('BackgroundColor', vs(k).color), 'cell', [k 2]);
            end
        end
        if sel > n, sel = 0; end
    end

    function dt = dtOf(v)
        dt = 0;
        if numel(v.time) > 1, dt = v.time(2) - v.time(1); end
    end

    function onEdit(e)
        if e.Indices(2) == 1
            h.setShow(e.Indices(1), logical(e.NewData));
        end
    end

    function onSelect(e)
        if isempty(e.Indices), sel = 0; else, sel = e.Indices(1,1); end
    end

    function goTo()
        if sel < 1
            uialert(fig, 'Select a vessel (a row of the table) first.', 'Saved vessels');
            return
        end
        h.goTo(sel);
    end

    function setAll(tf)
        h.setAll(tf);
        refresh();
    end

    function removeSel()
        if sel < 1
            uialert(fig, 'Select a vessel (a row of the table) first.', 'Saved vessels');
            return
        end
        vs = h.getVessels();
        ch = uiconfirm(fig, sprintf('Remove "%s" from the list of saved vessels?', vs(sel).name), ...
            'Delete vessel', 'Options', {'Delete', 'Cancel'}, 'DefaultOption', 2, 'CancelOption', 2, 'Icon', 'warning');
        if strcmp(ch, 'Delete')
            h.remove(sel);
            sel = 0;
            refresh();
        end
    end

    function closeWin()
        if isvalid(fig), delete(fig); end
    end
end