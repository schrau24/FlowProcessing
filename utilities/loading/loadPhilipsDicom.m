function [nframes, res, fov, pixdim, timeres, v, MAG, magWeightVel, angio, vMean, VENC, ori] = ...
    loadPhilipsDicom(directory)

warning('off','all');

%%
disp('Loading data')

% subfolders
subfolders = dir(directory); subfolders = subfolders(3:end);

% if only 2 subfolders, we check if they are 'Mag' and 'Phase', then update
% subfolder names appropriately
if length(subfolders) == 2
    if any(contains({subfolders.name}, 'mag')) || any(contains({subfolders.name}, 'Mag')) && any(contains({subfolders.name}, 'Phase'))
        if find(contains({subfolders.name},'Phase')) == 1
            subfolders = subfolders([2 1]);
        end
        subsubfolders = dir(fullfile(directory,'Phase')); subsubfolders = subsubfolders(3:end);
        subfolders(2).name = fullfile('Phase',subsubfolders(1).name);
        subfolders(3).name = fullfile('Phase',subsubfolders(2).name);
        subfolders(4).name = fullfile('Phase',subsubfolders(3).name);
    end
end
isEnhancedDicom = 0; vCount = 0;
for ii = 1:4
    files = dir(fullfile(directory,subfolders(ii).name)); files = files(3:end);
    if files(1).isdir && length(files) == 1
        files = dir(fullfile(files(1).folder,files(1).name)); files = files(3:end);
    end
    info = dicominfo(fullfile(files(end).folder,files(end).name));
    tmp = dicomCollection(fullfile(directory,subfolders(ii).name));
    % need to sort to keep in order!
    tmp{1,'Filenames'}{1} = sort(tmp{1,'Filenames'}{1});
    % if the tmp table has more than one row, we have enhanced dicoms,
    % which have different headers and data format to sort through
    if ii == 1
        if size(tmp,1) > 1 || length(files) == 1
            isEnhancedDicom = 1;
            if length(files) > 1
                nslices = size(tmp,1);
                nframes = tmp{1,'Frames'};
                timeres = info.CardiacRRIntervalSpecified/nframes;
                pixdim = [info.PerFrameFunctionalGroupsSequence.Item_1.PixelMeasuresSequence.Item_1.PixelSpacing; ...
                    info.PerFrameFunctionalGroupsSequence.Item_1.PixelMeasuresSequence.Item_1.SliceThickness]';
            else
                % loop through frame items and store triggers
                % and slices
                count = 0; nTotalImgs = tmp{1,'Frames'}; pcaFlag = 0;
                for nn = nTotalImgs-100:nTotalImgs
                    count = count + 1;
                    eval(sprintf('aa=info.PerFrameFunctionalGroupsSequence.Item_%i;',nn))
                    tt(count) = aa.CardiacSynchronizationSequence.Item_1.NominalCardiacTriggerDelayTime;
                    IOP = aa.PlaneOrientationSequence.Item_1.ImageOrientationPatient;
                    IPP = aa.PlanePositionSequence.Item_1.ImagePositionPatient;
                    R = IOP(1:3);
                    C = IOP(4:6);
                    normal = cross(R, C);
                    calculatedSliceLocation = dot(IPP, normal);
                    sl_loc(count) = calculatedSliceLocation;
                    if strcmp(aa.Private_2005_140f.Item_1.Private_2005_1011,'M')
                        pcaFlag = 1;
                    end
                end
                tt = unique(tt); sl_loc = unique(sl_loc);
                nframes = length(tt);               % number of reconstructed frames
                timeres = mean(diff(tt));           % temporal resolution, in ms
                nslices = tmp{1,'Frames'}/nframes;
                if pcaFlag; nslices = nslices/2; end
                pixdim =[info.PerFrameFunctionalGroupsSequence.Item_1.PixelMeasuresSequence.Item_1.PixelSpacing;...
                    mean(diff(sl_loc))]';
            end
        else
            count = 0;
            for nn = 1:length(files)
                count = count + 1;
                aa = dicominfo(fullfile(files(nn).folder,files(nn).name));
                tt(count) = aa.TriggerTime;
                sl_loc(count) = aa.SliceLocation;
            end
            tt = unique(tt); sl_loc = unique(sl_loc);
            nframes = length(tt);               % number of reconstructed frames
            timeres = mean(diff(tt));           % temporal resolution, in ms
            nslices = length(files)/nframes;
            pixdim = [info.PixelSpacing(1) info.PixelSpacing(2) mean(diff(sl_loc))];
        end
        res = [tmp{1,'Rows'} tmp{1,'Columns'} nslices];
        fov = pixdim.*res/10;                       % Field of view in cm
    end

    if isEnhancedDicom; img_out = zeros([res,nframes]); end
    for table_row = 1:size(tmp,1)
        try
            [img, spatial, dim] = dicomreadVolume(tmp,sprintf('s%i',table_row));
        catch
            try
                [img, spatial, dim] = dicomreadVolume(fullfile(subjectFolder,f_4Dflow(ii).name));
            catch
                [img, spatial, dim] = dicomreadVolume(fullfile(files(end).folder,files(end).name));
            end
        end
        if isEnhancedDicom
            try
                if length(files)==1
                    if size(img,4) ~= nslices*nframes
                        img = img(:,:,:,1:nslices*nframes);
                    end
                    img_out = double(reshape(img,[res(1:3) nframes]));
                end
            catch
                img_out(:,:,table_row,:) = double(img);
            end
        else
            img_out = double(permute(reshape(img,[res(1:2) nframes res(3)]),[1 2 4 3]));
        end
    end

    isMag = 0;
    if isEnhancedDicom
        isMag = contains(info.ComplexImageComponent,'MAGNITUDE');
    else
        isMag = contains(info.ImageType,'\M\');
    end
    if isMag
        MAG = img_out;
        MAG = MAG/max(abs(MAG(:)));
    else            % '\P\ or 'PHASE'
        vCount = vCount+1; vDir = [];
        % velocity info
        if isEnhancedDicom
            img_out = img_out*info.PerFrameFunctionalGroupsSequence.Item_1.PixelValueTransformationSequence.Item_1.RescaleSlope + ...
                info.PerFrameFunctionalGroupsSequence.Item_1.PixelValueTransformationSequence.Item_1.RescaleIntercept;
            dirs = {'rl','ap','fh'};    % convention for HFS scans
            dcmorient = IOP;
            rowDir = dirs{find(abs(dcmorient(1:3)) > 0.6)};
            colDir = dirs{find(abs(dcmorient(4:6)) > 0.6)};
            if strcmp(rowDir,'ap') && strcmp(colDir,'rl')
                tmpOri = 'Tra';
            elseif strcmp(rowDir,'rl') && strcmp(colDir,'fh')
                tmpOri = 'Cor';
            elseif strcmp(rowDir,'ap') && strcmp(colDir,'fh')
                tmpOri = 'Sag';
            else
                warning('unknown image orientation, assuming transversal');
                tmpOri = 'Tra';
            end

            % the venc is determined differently for different scanner
            % types
            % https://dicom.nema.org/dicom/supps/sup49_30.pdf
            VENC = info.PerFrameFunctionalGroupsSequence.Item_1.MRVelocityEncodingSequence.Item_1.VelocityEncodingMaximumValue * 10;    % in mm/s
            tmpVDir = info.PerFrameFunctionalGroupsSequence.Item_1.MRVelocityEncodingSequence.Item_1.VelocityEncodingDirection;
            switch tmpOri
                case 'Tra'
                    dirs = {'rl','ap','through'};
                    vDir = dirs{find(abs(tmpVDir)>0.6)};
                case 'Cor'
                    dirs = {'rl','through','fh'};
                    vDir = dirs{find(abs(tmpVDir)>0.6)};
                case 'Sag'
                    dirs = {'through','ap','fh'};
                    vDir = dirs{find(abs(tmpVDir)>0.6)};
            end

        else
            img_out = img_out*info.RescaleSlope + info.RescaleIntercept;
            dirs = {'rl','ap','fh'};    % convention for HFS scans
            dcmorient = info.ImageOrientationPatient;
            rowDir = dirs{find(abs(dcmorient(1:3)) > 0.6)};
            colDir = dirs{find(abs(dcmorient(4:6)) > 0.6)};
            if strcmp(rowDir,'ap') & strcmp(colDir,'rl')
                tmpOri = 'Tra';
            elseif strcmp(rowDir,'rl') && strcmp(colDir,'fh')
                tmpOri = 'Cor';
            elseif strcmp(rowDir,'ap') && strcmp(colDir,'fh')
                tmpOri = 'Sag';
            else
                warning('unknown image orientation, assuming transversal');
                tmpOri = 'Tra';
            end
            VENC = abs(info.RescaleIntercept)*10;              % venc, in mm/s

            % Velocity encoding direction of this series from the header
            % (patient axes: x = RL, y = AP, z = FH), so the assignment does not
            % depend on the order of the phase folders. Not every dicom reader
            % names the standard tag, so the Philips private 'PC Velocity'
            % (2001,101A) and the protocol name ('..._P_RL', 'P_AP', 'P_FH') are
            % used as well.
            vecV = [];
            if isfield(info,'VelocityEncodingDirection') && numel(info.VelocityEncodingDirection) == 3
                vecV = double(info.VelocityEncodingDirection(:))';
            elseif isfield(info,'Private_2001_101a') && isnumeric(info.Private_2001_101a) && numel(info.Private_2001_101a) == 3
                vecV = double(info.Private_2001_101a(:))';
            elseif isfield(info,'ProtocolName')
                tok = regexp(info.ProtocolName,'P_(RL|AP|FH)','tokens','once');
                if ~isempty(tok), vecV = double(strcmp(tok{1},{'RL','AP','FH'})); end
            end
            if ~isempty(vecV) && max(abs(vecV)) > 0
                vecV = vecV/max(abs(vecV));
                if nnz(abs(vecV) > 0.6) == 1
                switch tmpOri
                    case 'Tra'
                        dirs = {'rl','ap','through'};
                    case 'Cor'
                        dirs = {'rl','through','fh'};
                    case 'Sag'
                        dirs = {'through','ap','fh'};
                end
                    vDir = dirs{find(abs(vecV) > 0.6, 1)};
                end
            end
        end

        switch tmpOri
            case 'Tra'
                if isempty(vDir)        % no header information: assume the order of the phase folders (RL, AP, FH)
                    dirsTra = {'rl','ap','through'};
                    vDir = dirsTra{vCount};
                end
                % dim 1 of the volume runs along the column direction of the
                % image (colDir), dim 2 along the row direction (rowDir)
                if strcmp(vDir,'through')
                        vz = img_out*10;
                elseif strcmp(vDir,colDir)
                    vx = img_out*10;
                elseif strcmp(vDir,rowDir)
                        vy = img_out*10;
                end
            case 'Cor'
                if ~isempty(vDir)       % direction known from the header
                    switch vDir
                        case 'through'  % through-plane, anterior-posterior
                            vz = img_out*10;
                        case 'rl'       % right-left
                            vy = img_out*10;
                        case 'fh'       % foot-head
                            vx = img_out*10;
                    end
                else                    % fall back on the order of the phase folders (RL, FH, AP)
                switch vCount
                    case 3  % through-plane, anterior-posterior
                        vz = img_out*10;
                    case 1  % right-left
                        vy = img_out*10;
                    case 2  % foot-head
                        vx = img_out*10;
                    end
                end
            case 'Sag'
                if ~isempty(vDir)
                    switch vDir
                        case 'through'
                            vz = img_out*10;
                        case 'fh'
                            vx = img_out*10;
                        case 'ap'
                            vy = img_out*10;
                    end
                else
                    switch vCount
                        case 3  % anterior-posterior
                            vy = img_out*10;
                        case 1  % through-plane, right_left
                            vz = img_out*10;
                        case 2  % foot-head
                            vx = img_out*10;
                    end

%                     switch vCount
%                         case 2  % anterior-posterior
%                             vy = img_out*10;
%                         case 1  % through-plane, right_left
%                             vz = img_out*10;
%                         case 3  % foot-head
%                             vx = img_out*10;
%                     end
                end
        end
    end
end

%% velocity signs from the image geometry
% Velocity along RL, AP and FH is positive towards L, P and H (DICOM patient
% axes: x = left, y = posterior, z = head). Volume dim 1 runs along the column
% direction of the image, dim 2 along the row direction and dim 3 (slices)
% along the slice normal (slices sorted along the normal). A dimension that
% runs towards R, A or F therefore needs a sign change.
rowVec = double(dcmorient(1:3)); rowVec = rowVec(:)';
colVec = double(dcmorient(4:6)); colVec = colVec(:)';
dimVec = [colVec; rowVec; cross(rowVec, colVec)];
vSign  = ones(1,3);
for dd = 1:3
    [~, axd] = max(abs(dimVec(dd,:)));
    vSign(dd) = sign(dimVec(dd,axd));
end
fprintf('Velocity signs from the header geometry (vx vy vz): %+.0f %+.0f %+.0f\n', vSign);

%% manually change velocity directions depending on scan orientations

% velocity directions correspond to the following:
% vx: in-plane up-down
% vy: in-plane right-left
% vz: through-plane
switch tmpOri % orientation number (1 - axial, 2 - sagittal, 3 - coronal)
    case 'Tra'
        ori.label = 'axial';
        ori.vxlabel = 'R-L';
        ori.vylabel = 'A-P';
        ori.vzlabel = 'F-H';
        % labels follow the image geometry: dim 1 runs along colDir, dim 2 along rowDir
        try
            axLab = struct('rl','R-L','ap','A-P','fh','F-H');
            ori.vxlabel = axLab.(colDir);
            ori.vylabel = axLab.(rowDir);
            thirdDir = setdiff({'rl','ap','fh'},{colDir,rowDir});
            ori.vzlabel = axLab.(thirdDir{1});
        catch
        end
        vx = vSign(1)*vx; vy = vSign(2)*vy; vz = vSign(3)*vz;
    case 'Sag'
        ori.label = 'sagittal';
        vx = -vx;
        ori.vxlabel = 'F-H';
        ori.vylabel = 'A-P';
        ori.vzlabel = 'R-L';
    case 'Cor'
        ori.label = 'coronal';
        vx = vSign(1)*vx; vy = vSign(2)*vy; vz = vSign(3)*vz;
        ori.vxlabel = 'H-F';
        ori.vylabel = 'R-L';
        ori.vzlabel = 'A-P';
end

%%
v = cat(5,vx,vy,vz); v = permute(v, [1 2 3 5 4]);
clear vx vy vz
% flip z direction
% v = flip(v,3);

% take the means
vMean = mean(v,5);
MAG = MAG./max(MAG(:));

[magWeightVel, angio] = calc_angio(MAG, v, VENC);

disp('Load Data finished');
return