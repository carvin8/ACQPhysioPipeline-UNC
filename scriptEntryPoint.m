% participantDirPath = "...\0-Data\1-RawData";
% 
% taskSegmentation = struct('name', {}, 'events', {});
% 
% scriptDir = fileparts(mfilename('fullpath'));
% addpath(genpath(fullfile(scriptDir, 'utils')));
% 
% participantsFiles = string({dir(fullfile(participantDirPath, "*.acq")).name}).';
% participants = erase(participantsFiles, ".acq");
% 
% for i = 1:length(participants)
%     participantFile = participants(i) + ".acq";
%     participantDataPath = fullfile(participantDirPath, participantFile);
%     participant = Participant(participantDataPath);
%     participant.runPreprocessing( ...
%         save=true, ...
%         ecgArtifactRejectionMethod="semiauto", ...
%         taskSegmentation=taskSegmentation, ...
%         sourcesToExtract=["ECG","EDA"]);
% end

cd '/Users/depend/Documents/NeuroMap Study/ACQPhysioPipeline-main'
addpath('/Users/depend/Documents/NeuroMap Study/ACQPhysioPipeline-main/ledalab-349')

participantDirPath = '/Users/depend/Documents/Physio';

taskSegmentation = struct( ...
    'name',{'SDTT','Control Panel','Vanilla Baseline','Affect Grid'}, ...
    'events', {{ {1,2,3,5,6,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26} }, { {101,103,109,159,111,117,119,149,158,159,165,166,167,168,181,182,183,184,185,186,187,188,209} }, { {27,29,30,31,32,28} }, { {7,8} }} );

scriptDir = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(scriptDir, 'utils')));

participantsFiles = string({dir(fullfile(participantDirPath, "*.acq")).name}).';

participants = erase(participantsFiles, ".acq");

for i = 1:length(participants)
    participantFileName = split(participants(i),"_");
    participantId = participantFileName(1);
    %if(~strcmp(participantId, "153"))
    %    continue
    %end
    % disp(participantId)
participantFile = participants(i) + ".acq";
participantDataPath = fullfile(participantDirPath, participantFile);
participant = Participant(participantDataPath);
participant.runPreprocessing( ...
    save=true, ...
    ecgArtifactRejectionMethod="semiauto", ...
    taskSegmentation=taskSegmentation, ...
    sourcesToExtract=["ECG", "EDA"]);
end
