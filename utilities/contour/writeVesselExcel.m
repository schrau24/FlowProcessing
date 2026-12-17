function sheet = writeVesselExcel(filename, v)
% writeVesselExcel  Write the waveforms of a saved vessel as a sheet of an Excel workbook
%
%   sheet = writeVesselExcel(filename, v)
%
%   v : struct with name, idx (centerline point, may be NaN), center (1x3, voxels), T, V2 (plane
%       normal and in-plane axis), time (ms), flow (mL/s), meanV (cm/s), area (cm^2), source
%       (cellstr per frame: 'automatic' / 'hand-edited' / 'no contour', optional), angle (deg to the
%       stored normal, optional)
%
%   The sheet is named after the vessel (characters that Excel does not allow are replaced, at
%   most 31 characters). An existing workbook gets the sheet added; a sheet with the same name is
%   replaced. Table (A:E): time, flow, mean through-plane velocity, area, contour source per
%   frame. Summary and plane geometry from column G.

name = char(v.name);
sheet = regexprep(name, '[\\/?*\[\]:]', '_');
sheet = sheet(1:min(31, numel(sheet)));
if isempty(sheet), sheet = 'Vessel'; end

nf = numel(v.flow);
if isfield(v, 'source') && numel(v.source) == nf
    src = v.source(:);
else
    src = repmat({'-'}, nf, 1);
end
t = v.time(:);
dt = 0;
if numel(t) > 1, dt = t(2) - t(1); end

Tb = table(t, v.flow(:), v.meanV(:), v.area(:), src, ...
    'VariableNames', {'Time_ms', 'Flow_mL_s', 'MeanVelocity_cm_s', 'Area_cm2', 'Contour'});

T  = v.T(:)' / norm(v.T);
V2 = v.V2(:)' - dot(v.V2(:)', T) * T;  V2 = V2 / norm(V2);
V3 = cross(T, V2);
[pk, ipk] = max(v.flow);
meta = { ...
    'Vessel / contour',               name; ...
    'Centerline point',               v.idx; ...
    'Saved',                          datestr(now, 'yyyy-mm-dd HH:MM'); ...
    'Time resolution (ms)',           dt; ...
    'Total flow (mL/cycle)',          sum(v.flow) * dt / 1000; ...
    'Peak flow (mL/s)',               pk; ...
    'Time of peak flow (ms)',         t(ipk); ...
    'Max area (cm^2)',                max(v.area); ...
    'Plane centre (voxels, dim1 dim2 dim3)', sprintf('%.2f  %.2f  %.2f', v.center); ...
    'Plane normal',                   sprintf('%.4f  %.4f  %.4f', T); ...
    'In-plane axis 2 (vertical axis of the images)',   sprintf('%.4f  %.4f  %.4f', V2); ...
    'In-plane axis 3 (horizontal axis of the images)', sprintf('%.4f  %.4f  %.4f', V3)};
if isfield(v, 'angle') && ~isempty(v.angle)
    meta(end+1, :) = {'Angle to stored normal (deg)', v.angle};
end
if isnan(v.idx), meta{2, 2} = 'not on the current centerline'; end

try
    writetable(Tb, filename, 'Sheet', sheet, 'Range', 'A1', 'WriteMode', 'overwritesheet');
catch
    writetable(Tb, filename, 'Sheet', sheet, 'Range', 'A1');         % older MATLAB: no WriteMode
end
writecell(meta, filename, 'Sheet', sheet, 'Range', 'G1');
end
