# FlowProcessing User Manual

## Information  <a name="information"></a>
Date: December 17, 2026\
Author: Eric M. Schrauben, PhD\
e.m.schrauben@amsterdamumc.nl

This software builds from previous work, and the use of this tool should be associated and cited with the following references:\
[E. Schrauben, et al. “Fast 4D flow MRI intracranial segmentation and quantification in tortuous arteries.” JMRI 2015](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4592372/)\
[E. Schrauben, et al. “A Pulse Wave Velocity Calculation Tool for 4D flow MRI – Data Requirements and Application in Marfan Patients.” ISMRM 2021](https://cds.ismrm.org/protected/21MProceedings/PDFfiles/2091.html)\
<img src="img1.png?raw=true" width="900px">

# Table of Contents
1. [Information](#information)
2. [Getting started](#getting-started)
   1. [Installation](#installation)
   2. [Data needed](#data-needed)
      1. [Philips par/rec](#philips-parrec)
      2. [DICOM (any vendor)](#dicom)
      3. [mrStruct](#mrstruct) 
   3. [Starting the tool](#starting-the-tool)
3. [Loading and Preprocessing tab](#loading-preprocessing)
   1. [Load Data](#load-data)
   2. [Load Segmentation](#load-segmentation)
      1. [Manual segmentation update](#manual-segmentation-update)
   3.  [Crop Data](#crop-data)
   4.  [Corrections](#corrections)
      1. [Velocity Unwrapping](#velocity-unwrapping)
      2. [Divergence Free](#divergence-free)
   5. [Processing](#processing)
      1. [Maps](#maps)
      2. [Flow](#flow)
4. [Velocity Unwrapping tab](#velocity-unwrapping-tab)
5. [Maps tab](#maps-tab)
      1. [What can be visualized and quantified](#overview)
      2. [Navigating the 3D viewers](#viewer-navigation)
      3. [Vector, streamline and pathline display](#vis-panel)
      4. [Visualization options dialog](#vis-options)
      5. [Maps](#map-panel)
      6. [Time frames and playback](#playback)
      7. [Save animation](#save-animation)
      8. [Map ROI analysis](#map-roi-analysis)
      9. [Map volume analysis](#map-volume-analysis)
6. [Flow and Pulse Wave Velocity tab](#flow-and-pulse-wave-velocity-tab)
      1. [Checking and smoothing the centerline](#centerline-smoothing)
      2. [Flow results](#flow-results)
      3. [Inspecting a centerline point](#flow-click)
      4. [Adjusting the plane and contour of a point](#plane-edit)
      5. [PWV calculation](#pwv-calculation)
      6. [Save results](#save)
7. [Manage Workspace tab](#manage-workspace-tab)
      1. [Save data/settings](#save-tool)
      2. [Restore data/settings](#restore-tool)
      3. [Reset tool](#reset-tool)

## Getting started  <a name="getting-started"></a>
### Installation  <a name="installation"></a>
This tool is built using Matlab's appdesigner functionality. It was built using Matlab version 2021a; it is therefore recommended to use this version or **newer** for running this tool. Download and unzip the files. All functionality is built into FlowProcessing.m file and the corresponding utilities/subfolder.

Additionally, the use of this software requires the following Matlab toolboxes:
- Signal Processing Toolbox
- Image Processing Toolbox
- Statistics and Machine Learning Toolbox
- Computer Vision Toolbox

### Data needed  <a name="data-needed"></a>
The tool optionally works on 4D flow in different formats, listed and explained below (DICOM from Philips, Siemens, GE or United Imaging; Philips .par/.rec; mrStruct). For other formats, please contact e.m.schrauben@amsterdamumc.nl to update functionality.

The anatomical orientation (the labels of the orientation marker in the 3D views) and the velocity directions are derived from the file headers (for Philips .par/.rec files from the per-slice orientation, for dicoms from the image orientation and the velocity encoding information). If the vectors in the Maps tab look wrong for your data, the `Flip vx`, `Flip vy` and `Flip vz` checkboxes on the Maps tab flip the corresponding velocity direction.
#### Philips .par / .rec <a name="philips-parrec"></a> 
Reconstructed .par / .rec files from a Philips 4D flow acquisition can be directly loaded in. All files shouled be located within a single folder. The typical fileordering would be as follows as follows:\
SUBJECTID or other identifier_1.par, SUBJECTID or other identifier_1.rec\
SUBJECTID or other identifier_2.par, SUBJECTID or other identifier_2.rec\
SUBJECTID or other identifier_3.par, SUBJECTID or other identifier_3.rec

Note: some delayed reconstructed Philips .par / .rec data does not fit this data structure. The tool will try to parse the different .par files and load them accordingly.

#### DICOM (any vendor) <a name="dicom"></a> 
Reconstructed 4D flow .dcm files from Philips, Siemens, GE and United Imaging scanners are loaded with one option. Select the parent folder of the scan: all files below it are read, with any folder structure (one folder per series, everything in one folder, Mag / Phase folders, ...). Both classic (one image per file) and enhanced (multi-frame) DICOM are supported.

The tool finds the magnitude and the 3 velocity encoding directions from the dicom headers (image type, velocity encoding direction and VENC, including the Philips and Siemens private tags), so the naming and order of the files and folders do not matter. Other series in the folder (for example localizers) are ignored when their geometry differs from the 4D flow scan. Oblique acquisitions are supported: the measured velocities are projected on the image axes.

If the folder holds more than one 4D flow scan (for example a repeated scan), a list is shown to choose the scan to load.

The Matlab command window shows what was found (vendor, matrix size, the encoding direction and VENC of each velocity series). The same summary is shown when hovering over the scan information table, and a warning appears when the loader had to make an assumption (velocity directions not in the headers, VENC not found, no magnitude images), so the loaded data can be checked. Reading many files takes some time; with the Parallel Computing Toolbox the files are read in parallel.

#### Pre-processed mrStruct files <a name="mrstruct"></a> 
Pre-processed mrStruct files, which are exported from the Northwestern Matlab based tool, consist of a mag_struct.mat and vel_struct.mat, which load directly into this tool.\
Note this data does not contain orientation information.

### Starting the tool  <a name="starting-the-tool"></a>
Within Matlab, navigate to the folder containing FlowProcessing.m. Type this into your command window:\
`FlowProcessing`

## Loading and Preprocessing Tab  <a name="loading-preprocessing"></a>
### Load Data  <a name="load-data"></a>
<img src="img2.png?raw=true" width="450px">

Click `Load 4D flow Data` \
You will be prompted: first to select the file type to load, and second to select either the file (Philips - one of the reconstructed .rec files, mrStruct files) or folder (DICOM: the parent folder of the scan).

After loading completion, the tool 4D flow acquisition image information is displayed, as well as axial, coronal, and sagittal maximum intensity projections using a calculated angiographic image. An automated thresh-holding of the angiogram is used to display a 3D isosurface within the field of view. The 3D view can be rotated by dragging with the mouse, zoomed with the scroll wheel, and reset with the `Reset view` button (or the `r` key); see [Navigating the 3D viewers](#viewer-navigation):

<img src="img3.png?raw=true" width="450px">

#### Load Segmentation  <a name="load-segmentation"></a>
Using the `Load Segmentation` button, pre-segmented PC angiograms can be loaded in one of three formats: 
- dicoms, .dcm suffix
- nifti, .nii suffix
- nifti, .nii.gz suffix
  
<img src="img4.png?raw=true" width="450px">

##### Manual segmentation update  <a name="manual-segmentation-update"></a>
The user can manually update the thresh-holded or manually segmentated isosurface with the `Manual segmentation update` button.\
An external 3D viewer, [imtool3d](https://github.com/tanguyduval/imtool3D_td), loads the current segmentation and angiogram:

<img src="img5.png?raw=true" width="600px">

### Crop Data  <a name="crop-data"></a>
Cropping of data to include only the vessels of interest is recommended and can be performed using the individual `Crop` button above each MIP.
#### Auto-crop
Once a segmentation has been loaded (`Load Segmentation`) or updated with the `Manual segmentation update` button, an `Auto-crop Data` button appears. It crops all data to the bounding box of the segmentation, with a border of 1 voxel on every side, and then disables the other crop buttons (the same as pressing `Finished Cropping`). Time frames chosen in 'frames to use' are applied at the same time. If you wish to crop by hand instead, use the `Crop button`s and `Finished Cropping` before using the auto-crop.
#### Optional cropping in time
Using the 'View Data' button, the user can check data quality (magnitude plus 3 velocity directions over time). The user can also crop the data in time (e.g. only saving systolic phases) by setting the ‘frames to use’ field. The MIP is updated accordingly.

### Corrections  <a name="corrections"></a>
#### Velocity Unwrapping <a name="velocity-unwrapping"></a>
Clicking the `Velocity Unwrapping` button opens the [Velocity Unwrapping tab](#velocity-unwrapping-tab), and generates an initial display of 3 velocity directions within the current segmentation, per slice and time frame:

<img src="img8.png?raw=true" width="600px">

#### Divergence Free <a name="divergence-free"></a>
Clicking the `Divergence Free` button automatically performs a [divergence-free wavelet denoising](https://onlinelibrary.wiley.com/doi/full/10.1002/mrm.25176) on the 4D flow velocity field within the current segmentation. This denoising code was adapted from open source [software](https://frankong.com/).

NOTE: Matlab mex files for DFW are system (Windows, Linux, Mac) dependent. Thus upon first usage, mex files need to be compiled. This is accomplished using the following commands in the Matlab command window:
```
cd utilities\corrections\DFW\
mexMake
cd ..\..\..
```

### Processing  <a name="processing"></a>
#### Maps <a name="maps"></a>
Clicking the `Maps` button opens the [Maps tab](#maps-tab), and generates an initial view of 3D velocity vectors within the segmentation as well as an options dialog for viewing (see the [Maps tab](#maps-tab) for everything that can be visualized and quantified here):

<img src="img6.png?raw=true" width="600px">

#### Flow <a name="flow"></a>
Clicking the `Flow` button (extract centerlines, calculate flows) opens the [Flow and Pulse Wave Velocity tab](#flow-and-pulse-wave-velocity-tab). The current segmentation is used to extract centerlines for all vascular branches. The initial view shows these branches in 3D with their corresponding branch numbers:

<img src="img7.png?raw=true" width="150px">

## Velocity Unwrapping Tab  <a name="velocity-unwrapping-tab"></a>
Velocity unwrapping can be performed in three ways:
- (automatic) [Laplacian unwrapping](https://onlinelibrary.wiley.com/doi/10.1002/jmri.25045): this is recommended as a first step
- (semi-automatic) using the `Automatic unwrap slice`: assumes previous time frame in current slice is not wrapped, and identifies pixels that are wrapped in the current frame automatically
- Manual unwrap: if `Unwrap manually` checkbox is on, clicking in the corresponding velocity direction will manually unwrap the selected pixel

## Maps Tab  <a name="maps-tab"></a>
This tab is used for visualization and quantification of the 4D flow data. It has two 3D/2D viewers side by side:
- the **left panel** (the *visualization* viewer) shows velocity vectors, streamlines or pathlines together with the vessel surface
- the **right panel** (the *map* viewer) shows a calculated map (e.g. wall shear stress or peak velocity)

Both panels follow the same time frame, which is controlled with the time frame spinner. A separate [Visualization options dialog](#vis-options) controls colors, scales and other display settings.

### What can be visualized and quantified  <a name="overview"></a>
| Visualization (left panel) | Display types | Notes |
|---|---|---|
| 'None' | - | the left viewer is switched off entirely (useful when only a map is of interest, and faster) |
| 'segmentation' | vectors, streamlines | whole segmented vessel |
| 'slice-wise' | vectors | a single slice, overlaid on the magnitude image |
| 'centerline contours' | vectors, streamlines, pathlines | seeded from selected centerline cross sections (flow must be calculated first) |

| Map (right panel) | Units | Display | Quantification |
|---|---|---|---|
| wall shear stress | Pa | on the 3D vessel surface | ROI (projected onto the surface), volume |
| peak velocity | cm/s | projected through the current slice orientation | ROI, volume |
| mean velocity | cm/s | projected through the current slice orientation | ROI, volume |
| kinetic energy | µJ | projected through the current slice orientation | ROI, volume |
| energy loss | mW | projected through the current slice orientation | ROI, volume |
| vorticity | rad | projected through the current slice orientation | ROI, volume |

For every map the time behavior can be chosen with the `MapTime` dropdown: 'time-resolved' (follows the current time frame), 'time-averaged' or 'peak'. Quantitative results over the cardiac cycle are obtained with [Map ROI analysis](#map-roi-analysis) and [Map volume analysis](#map-volume-analysis), and are written to spreadsheets in a `map_results` folder.

### Navigating the 3D viewers  <a name="viewer-navigation"></a>
All 3D viewers in the tool (Loading tab, Maps tab and Flow and Pulse Wave Velocity tab) are used in the same way:

| Action | Result |
|---|---|
| click and drag in the viewer | rotate the 3D view |
| scroll wheel | zoom in/out |
| middle mouse button drag (or `shift` + left button drag) | pan (move) the 3D view |
| `Reset view` button, or `r` key | return to the default view (rotation, zoom and pan) |
| `Axial`, `Sagittal`, `Coronal` buttons (Maps tab, 'Quick view' at the right of the tab) | show the map in the chosen standard orientation |
| left/right arrow keys (Maps tab) | previous/next time frame |
| up/down arrow keys (Maps tab, slice-wise vectors) | previous/next slice |
| space bar (Maps tab) | start/stop [playback](#playback) |

Zoom and pan on the Maps tab are shared by the two panels, so both stay aligned and at the same scale.

<img src="viewer_interaction.png?raw=true" width="600px">

### Vector, streamline and pathline display  <a name="vis-panel"></a>
The left panel is set by two dropdown menus. The first menu selects where in the vessel the flow is displayed:
- 'None': no 3D display is shown in the left panel
- 'segmentation': vectors/streamlines are displayed over the whole 3D vessel surface. Note for streamlines the segmentation is automatically subsampled at 5x to reduce computational burden
- 'slice-wise': vectors within a single slice are overlaid on the magnitude image (vectors only; use the slice spinner or up/down arrow keys to change slice)
- 'centerline contours': vectors/streamlines/pathlines are seeded from the chosen centerline contours. Note flow must have been previously calculated in the [Flow and Pulse Wave Velocity tab](#flow-and-pulse-wave-velocity-tab) for this option. The contours to use are set in the [Visualization options dialog](#vis-options)

The second menu selects the display type:
- **Vectors**: arrows showing the velocity direction and magnitude at the current time frame
- **Streamlines**: lines tangent to the instantaneous velocity field at the current time frame (a "snapshot" of the flow, as if time were frozen)
- **Pathlines** (only with 'centerline contours'): the trajectory that a virtual particle follows over time as it is carried along by the time-varying flow. Particles are released from the selected centerline contours and tracked through all time frames until they leave the vessel segmentation. Pathlines are calculated once (a progress bar is shown) and then displayed per time frame. The length of time particles are tracked, and the time frame at which they are released, are set in the visualization options

Streamlines and pathlines are colored by velocity magnitude. Streamlines are drawn more transparent where velocity is low.

<img src="vecs.png?raw=true" width="600px">

<img src="streamlines.png?raw=true" width="400px">

<img src="pathlines.png?raw=true" width="200px">

### Visualization options dialog  <a name="vis-options"></a>
The `Visualization options` button opens a dialog with the display settings of both viewers. Changes are applied directly. The most important settings:

**Visualization panel (left)**
- *velocity scale (cm/s)*: minimum/maximum velocity of the color scale; velocities below the minimum are not shown
- *vector scale* and *subsample*: arrow size and how many vectors/streamlines/seed points are displayed
- *surface*: choose one of 'none', '3D surface' (isosurface of the angiogram) or 'segmentation surface'. Only one is shown at a time
- *surface color* and *opacity*: color of the surface (light gray, gray, white, black, light blue, yellow, red, blue) and its transparency (0 to 1), useful to see vectors or pathlines inside of the vessel
- *contour points* and *show planes*: for 'centerline contours', the centerline point numbers (e.g. `10:5:60`) whose contours are used as seeds, and whether to draw these planes
- *path length (s)*: for pathlines, the duration each particle is tracked in seconds. Leave blank to track for one full cardiac cycle. A value longer than one cardiac cycle is allowed: the flow is assumed to repeat, so the particles run on into the next cycle(s). The time frame spinner then runs past the last cardiac frame, so the longer trails can be followed (the maps keep showing the matching cardiac frame)
- *release frame*: for pathlines, the cardiac time frame(s) at which particles are released (1 = start of the cycle). Enter a single frame (`1`), a list (`1 8 15`) or a range (`1:7:21`) to release a new set of particles at each of these frames. Leave blank to release at every frame. Each release adds a full set of particles, so many release frames combined with many seed points can be slow; raise `Subsample` or use fewer release frames if needed. Each particle is tracked for the *path length* counted from its own release
- *interp x* (next to *show planes*): temporal interpolation factor for pathlines (1 = off, maximum 4). The velocity field is interpolated in time (periodic cubic), so a factor of *x* gives *x* times as many time frames: the particles advance in steps of 1/*x* of a frame, the time frame spinner, `Play` and `Save animation` run over *x* times as many frames, and the pathlines are smoother when few time frames were acquired. *Release frame* and the maps still refer to the measured frames, and *path length* stays in seconds. The calculation time and memory use increase with the factor
- *orientation marker*: shows/hides the anatomical orientation marker
- *colorbar Location*, *Colormap* (jet, parula, hot, spring, summer, autumn, winter, gray), *Text color* and *background color*: general appearance. The time frame label and spinner are automatically switched between white and black to stay readable on the chosen background

**Map panel (right)**
- *map scale*: minimum/maximum of the color scale of the selected map (defaults are chosen per map type)
- *erode mask 1 voxel*: erodes the segmentation by one voxel for the selected map, to exclude voxels at the vessel wall
- *map slice projection*: how the 3D map is projected to the 2D display: 'mean' or 'max' through the slice direction
- *smooth map*: 2x bicubic interpolation for a smoother-looking map. Smoothing is switched off automatically during ROI analysis
- *colorbar Location*, *Colormap* (also 'inverse jet'), *Text color* and *background color*: the background colour is also used for everything outside of the segmentation in the map, and for the lowest colour of the colormap


### Maps  <a name="map-panel"></a>
The map dropdown (right panel) selects the quantity to display: 'None' (hides the map viewer), wall shear stress, peak velocity, mean velocity, kinetic energy, energy loss or vorticity.
- [wall shear stress](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4329118/): needs to be calculated using the `(Re)Calculate Map` button, result is WSS over the whole 3D vessel surface. You will be asked for:
  - the frames to calculate: peak systole only (0) or all frames (1). Calculating all frames takes longer but enables time-resolved WSS and WSS analyses over the cardiac cycle
  - whether to use wall effects (0 or 1)
  - the blood viscosity in Pa·s (default 0.0032)
- peak velocity: projected through the current slice orientation
- mean velocity: projected through the current slice orientation
- kinetic energy: projected through the current slice orientation
- [energy loss](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4051863/): projected through the current slice orientation
- [vorticity](https://www.sciencedirect.com/science/article/pii/S1936878X23001493#bib21): projected through the current slice orientation

The projected maps can be viewed in the axial, sagittal or coronal orientation with the corresponding buttons. WSS is displayed on the 3D surface and can be freely rotated and zoomed.

<img src="maps.png?raw=true" width="600px">

### Time frames and playback  <a name="playback"></a>
The time frame spinner (or left/right arrow keys) steps through the cardiac cycle. The `Play` button (or the space bar) plays the time frames continuously in both panels; press again to pause. The playback speed is set with the frames-per-second box next to the button (1 to 10 fps, default 5).

Note that updating 3D graphics in Matlab is relatively slow. If the viewers cannot keep up with the requested rate (typically when whole-vessel streamlines or maps are shown), frames are skipped so the animation keeps its real speed. When playback stops, the achieved frame rate and the time spent per frame are printed in the Matlab command window. To speed up playback, switch the left or right panel off ('None'), reduce the subsampling, or avoid the 'smooth map' option.


### Save animation  <a name="save-animation"></a>
Clicking the `Save animation` button saves a .gif of all time frames of the velocity vectors/streamlines/pathlines and the selected map (if applicable). You are prompted for a file name and for the output frame rate (frames per second). The animation uses the current view (rotation and zoom) of the viewers, so rotate and zoom to the view of interest first.

The `Save rotated animation` button saves a .gif in which the 3D visualization makes one full 360° turn while the time frames cycle (180 frames at 10 fps). The zoom is set automatically so the vessel stays in view for the whole rotation. This option requires the visualization viewer to be showing the whole segmentation or centerline contours (it is not available for 'slice-wise' or 'None').

### Map ROI analysis <a name="map-roi-analysis"></a>
Clicking the `Map ROI analysis` button allows the user to draw an ROI (polygon) in the current selected map (displayed on the current time frame). Within the ROI all time frames are analyzed and an output image is shown with the ROI average and maximum over the cardiac cycle. The user has the option to save this figure and the corresponding summary statistics: they are written to `map_results/mapROI_results.xlsx` (one sheet per map, with columns for cardiac time, ROI average and ROI maximum) and to a .tiff image.

After saving, the same ROI can be re-used for the other maps (peak velocity, mean velocity, kinetic energy, energy loss and vorticity) with a single click, so these are all analysed on the identical region. If wall shear stress has been calculated, the ROI is also applied to the WSS map: the ROI is projected through the 3D volume onto the vessel surface, and the WSS values of the surface where the ROI projects are analyzed (WSS is skipped if the ROI does not overlap the WSS surface). Selected surface points are marked in the 3D view.

<img src="ROI.png?raw=true" width="600px">

### Map volume analysis <a name="map-volume-analysis"></a>
Similar to the Map ROI analysis, clicking the `Map volume analysis` button displays volumetric time-resolved results for the current selected map. Note this uses all voxels within the current segmentation. An output image and summary statistics are automatically saved to `map_results/mapVol_results.xlsx` (volume average, maximum and area under the curve per time frame; plus the integral and peak of the volume-average curve over the cardiac cycle) and a .tiff image. For wall shear stress calculated at peak systole only, the volume average and maximum are given but no time curve is shown.

#### note on map summary statistics:
Due to the nature of interpolation upon rotation, map summary statistics (quantitative volumetric parameters) are recommended only for orthogonal views (Axial, Sagittal, Coronal). Non-orthogonal views/quantitative volumetric parameters should be used with caution.

## Flow and Pulse Wave Velocity Tab  <a name="flow-and-pulse-wave-velocity-tab"></a>
To segment the vessel of interest, individual branches need to be selected. Input the corresponding branch numbers in Set branches for vessel, adding or removing branches when necessary. Add branches from most distal (downstream) to most proximal (upstream). 

Then click `Check centerline, calculate flow`. At each centerline point, an orthogonal cross section is calculated (using the norm of the centerline). Flow is calculated within each cross section over all cardiac time frames. Resulting cross section segmentations are displayed for certain distances along the vessel for visual inspection:

<img src="img9.png?raw=true" width="450px">

### Checking and smoothing the centerline  <a name="centerline-smoothing"></a>
After `Check centerline, calculate flow` you are asked 'Is this correct?':
- `Yes, continue`: use the selected branches
- `No, select new branches`: go back and change the branch numbers
- `Pick start/end points`: instead of using the branches, click the start and the end of the vessel of interest on the segmentation in a 3D figure (the clicks snap to the segmentation skeleton) and press Enter

The centerline is then smoothed with a spline and shown in an `Adjust spline smoothing` figure together with the cross-sectional planes (their width is set with the plane width field, in mm):
- *Smoothing (%)*: the percentage of the original centerline points that is used to fit the spline (1 to 50, default 10). A lower value gives a smoother centerline, a higher value follows the original centerline points more closely
- *Plane spacing*: every how many centerline points a plane is drawn (display only)
- the figure has the same mouse shortcuts as the other 3D views, to check that the planes are orthogonal to the centerline: drag with the left button to rotate, drag with the middle button (or shift + left button) to pan, use the mouse wheel to zoom, and double-click to return to the starting view

Click `Accept` to start the flow calculation with the chosen smoothing, or `Cancel` to go back.

### Flow results  <a name="flow-results"></a>
Resulting flow waveforms and values are shown for each centerline point. Subsets of points can be selected and shown using the PWV Points input and `Examine flow waveforms` button.

### Inspecting a centerline point  <a name="flow-click"></a>
The 3D view of the vessel on this tab uses the same mouse controls as the other viewers (drag to rotate, scroll to zoom, middle-button drag to pan, `Reset view` button or `r` key). The 3D view is coloured with the parameter chosen in the dropdown menu (total flow in mL/cycle, peak flow, mean velocity or peak velocity). Untick `show centerline` (below the 3D view) to hide the coloured centerline, its point numbers, the colorbar and the marker of the inspected point, which gives a clean view of the vessel surface with only the saved vessels that are ticked in the `Vessels...` list. Clicking on the centerline to inspect a point is switched off while it is hidden.

To inspect a single location, click (without dragging) on the vessel centerline. The nearest centerline point is then:
- marked with a white circle in the 3D view
- labelled with the value of the displayed parameter at that point (just the number, e.g. the total flow in mL/cycle)
- outlined with a faint line along the vessel contour (cross section) that is used for that point
- shown as a thick black line over the other waveforms, with its point number and distance along the vessel above the waveform plot

The point number is also printed in the Matlab command window, which makes it easy to find the point number of a location of interest when choosing the PWV Points. The `Reset view` button (or `r` key) resets the view and also removes this highlight.

<img src="flow_click.png?raw=true" width="600px">

### Adjusting the plane and contour of a point  <a name="plane-edit"></a>
Once a centerline point has been clicked, an `Update plane/contour` button appears in the 3D view. It lets you check and, if needed, correct the cross section that is used for that point: the orientation of the plane, and the contour of the vessel within it. This opens a dialog and adds an interactive plane to the 3D view.

**The dialog** shows, for the current plane:
- the angio image with the vessel contour (the image axes are labelled 'vertical axis' and 'horizontal axis', in red and blue)
- the segmentation (cross section) of the current time frame
- the magnitude image and the through-plane velocity image (cm/s) of the current time frame
- the flow waveform through the plane (blue), with the stored waveform of the original plane as a dashed gray line
- a text box with the plane normal, the angle to the original normal, the area, total flow, peak flow and mean through-plane velocity (with the stored values for comparison)

The dialog opens at the peak systolic frame. The time frame is set with the slider or with the left/right arrow keys.

**Rotating the plane.** The plane is shown in the 3D view as a semi-transparent square with its normal, its two in-plane axes and a ring around each axis. Drag the red ring to rotate the plane about its vertical axis, and the blue ring to rotate it about its horizontal axis (these are the vertical and horizontal axes of the images in the dialog). Dragging anywhere else rotates the 3D view, around the centre of the plane (not around the centre of the view), so the plane stays where it is on the screen while you look at it from other directions. Tick `view current vectors` (upper left of the 3D view, shown together with the `Update plane/contour` button) to draw the velocity vectors on the contour of the point in a single colour (magenta): they are taken at the time frame of peak flow through the contour, and while you rotate the plane they follow it, so you can check that the vectors are perpendicular to the plane. The spacing and length of the arrows follow the vis options dialog (`Subsample` and the quiver cutoff values). When you release the mouse button, the images, the contour, the area and the flow are recalculated for the new plane; the contour of the vessel in the new plane is found in the same way as in the original flow calculation. `Reset plane` returns to the original orientation. Rotate the plane first and edit the contour afterwards: changing the plane discards contours that were edited by hand.

**Editing the contour.** The contour can be edited for each time frame separately, so the area may change over the cardiac cycle:
- `Edit contour` places handles on a closed B-spline that follows the contour of the current time frame. Drag a handle in any of the four images (they all show the same contour). Double-click on the curve to add a handle there, right-click on a handle to remove it (at least 4 handles remain).
- `Delete contour` removes the contour of the current frame and asks how to draw a new one (`Draw new contour...` does the same for a frame that still has a contour). Choose **B-spline** (default): click points around the vessel in any of the four images and double-click (or right-click) to finish, the points become the handles of a smooth closed curve; **Freehand**: press the mouse button and draw the outline (if the drag is not registered, move the pointer along the outline and click to finish); or **Circle**: press at the centre and drag outwards (or click the centre and then click the edge). `Esc` cancels the drawing. The new contour can then be refined with its B-spline handles as above. If you cancel, the frame stays without contour (zero area and flow in that frame) and `Apply` asks for confirmation
- `Revert contour` goes back to the automatic contour in the current frame, `Revert all` in all frames
- `Copy to all frames` uses the contour of the current frame in every frame; `Copy to next frame` copies it to the next frame and moves there, so you can go through the cardiac cycle and make small adjustments at each frame
- time frames that were not edited keep their automatic contour
- when you open the dialog again for a point that was edited and applied before, the hand-edited frames start with the stored (edited) contour, not with the automatic one. `Revert contour` / `Revert all` go back to the automatic contour
- `Save as vessel...` adds the plane as it is shown in the dialog (also before pressing `Apply`) to the list of saved vessels. You are asked for a vessel name. The vessel name is added to the `Vessel` drop-down next to `Parameter` below the 3D view of the Flow tab: select a name to go back to that centerline point (it is highlighted as if you had clicked it, with its waveform and the `Update plane/contour` button). Each saved vessel keeps its name, location, plane, contour and waveforms (flow, mean velocity and area) as they were when you saved them; the saved waveform is shown as a dashed line next to the current one. Saving under an existing name replaces that vessel. The list is kept in the app state and also when the flow is calculated again (for example with another centerline): the vessels are then looked up on the new centerline (nearest point within 5 mm of the saved location). A vessel that is not on the new centerline can still be selected: its saved location, contour and waveform are shown, but it cannot be edited. Export to Excel is done from the `Vessels...` list (see below).

**Several saved vessels at once.** The `Vessels...` button next to the `Vessel` drop-down opens a window with the list of saved vessels. Tick the `Show` box of a vessel to draw its contour (at the frame of peak flow) and name in its own colour in the 3D view, and its saved waveform in the same colour on the waveform plot, with a legend; tick several to compare vessels, for example the ascending and descending aorta. The waveform plot shows the flow, or the mean velocity when a velocity parameter is chosen. `Show all` / `Hide all` change all boxes. Select a row and press `Go to vessel` to jump to it (as with the drop-down), or `Delete` to remove it from the list. `Export checked to Excel...` writes all ticked vessels to one workbook, one sheet per vessel, (an existing file gets new or replaced sheets). Each sheet has a table with, for every time frame, the time (ms), flow (mL/s), mean through-plane velocity (cm/s), area (cm^2) and whether the contour is automatic or hand-edited, and next to it the summary (total flow, peak flow and its time, maximum area) and the geometry of the plane (centre, normal and in-plane axes). The ticks are kept in the app state, and the vessels stay when the flow is recalculated.

**Saved vessels as sources in the Maps tab.** The ticked vessels are also the sources of the vectors, streamlines and pathlines of the Maps tab when the visualization viewer is set to `centerline contours`: they override the `contour points` of the vis options dialog (the field is disabled and its label shows how many saved vessels are used). Vectors start on the pixels of the contour of the vessel (frame 1, at the vessel's saved plane, so also its hand-edited contour and rotated plane), streamlines and pathlines are released from those pixels, and `show planes` draws the saved planes. Untick all vessels to return to the contour points. If the Maps tab is not shown when you tick a vessel, the visualization is updated when you open it. Pathlines and streamlines are recalculated every time the selection changes.

**Apply / Cancel.** `Apply` stores the new plane orientation, contours, areas and flow waveform for this centerline point. The Flow tab (3D colouring, waveforms) is updated, and the new planes are used when planes or contours are shown on the Maps tab. `Cancel` (or closing the dialog) leaves everything unchanged. Note that:
- calculated pulse wave velocity is not updated automatically: press `Calculate PWV` again after editing points
- running `Check centerline, calculate flow` again recalculates all points, and discards edits made here
- the contour from a hand edit is a fixed region: for data with a time-resolved segmentation it replaces the segmentation in the frames that you edited

### PWV calculation  <a name="pwv-calculation"></a>
For the subset of PWV points selected, PWV can be calculated using the `Calculate PWV` button. This calculation will use the dropdown menu selected calculation method. The following is an overview of available methods:
- [Wavelet](https://jcmr-online.biomedcentral.com/articles/10.1186/s12968-015-0164-7): wavelet cross-spectrum analysis to find waveform delays
- [XCorr](https://pubmed.ncbi.nlm.nih.gov/18504758/): cross correlation to find waveform delays
- [Maximum likelihood](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8504412/): best fit of a model of a velocity waveform and phase shifts depending on vascular depth and PWV as described in Björnfot et al.
- [Jarvis XCorr](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9387532/): cross correlation with mean/median values and 4 mm spacing as described in Jarvis et al.

### Save  <a name="save"></a>
Resulting flow and pulse wave velocity can be saved via the `Save` button. This will create a 'PWV_results' folder and the following outputs:
- an .xlsx spreadsheet with the calculated pulse wave velocity, all flow waveforms, velocity waveforms, and area waveforms over PWV points
- a Matlab .mat file with a 'results' struct containing scan information and outputs listed above
- a screenshot of the Flow and Pulse Wave Velocity tab

Below is an example screenshot:

<img src="img10.png?raw=true" width="600px">

## Manage Workspace tab <a name="manage-workspace-tab"></a>
This tab allows the user to save or restore the data/settings, or to reset the entire workspace

### Save data/settings <a name="save-tool"></a>
To save the entire app/tool data/settings into a Matlab struct, press the `Save app state` button. This stores the loaded and processed data, segmentations, the centerline and flow results (including planes and contours edited by hand), calculated maps and the state of the controls and the visualization options.

### Restore data/settings <a name="restore-tool"></a>
Restore the app/tool data/settings by pressing the `Restore app state` button. This will prompt selection of a pre-saved .mat file. The views of the Loading, Maps and Flow tabs are rebuilt from the restored data. Files saved with an earlier version of the tool do not contain the plane information of the centerline points (needed for the contour planes of the Maps tab and for [adjusting a plane](#plane-edit)); run `Check centerline, calculate flow` again after restoring such a file.

### Reset tool <a name="reset-tool"></a>
The `Clear app and restart` button resets all settings and clears the workspace. It is recommended to do this before starting any new analysis.