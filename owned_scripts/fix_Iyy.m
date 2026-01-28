% Script to permanently save/update a specific entry in the data dictionary

% --- Configuration ---
% Define the full path to your data dictionary file
dictionaryPath = '/home/pair-andres/Documents/Summer2025/Report1/sim_vehicle_dynamics/vehicle_model/vehicledynamics/datadict/vehicleparameters_vehdynsim.sldd'; 

% Define the exact name of the dictionary entry to save/update.
% This is the entry that holds your Iyy value.
entryNameToSave = 'VEH__VehicleData__I_K_Vehicle_kgm2__22';

% Define the specific numerical value you want to permanently save for this entry.
% For example, if your Iyy value should be 470.
desiredValue = 470; % <--- SET YOUR DESIRED Iyy VALUE HERE

% --- Main Script to Save to Dictionary ---
try
    disp(['Attempting to open dictionary for permanent update: ', dictionaryPath]);
    dictObj = Simulink.data.dictionary.open(dictionaryPath);
    disp('Dictionary opened successfully for update.');

    % Get the 'Design Data' section
    dDataSectObj = getSection(dictObj, 'Design Data');

    % Create a Simulink.Parameter object for the value.
    % This is the recommended way to store numerical values in data dictionaries.
    paramObj = Simulink.Parameter(desiredValue);
    paramObj.Description = 'Chassis inertia tensor component Iyy from VEH_VehicleData (Programmatically Set and Saved)';
    paramObj.DataType = 'double'; % Set appropriate data type (e.g., 'double', 'single', 'int32')

    % Check if the entry already exists in the 'Design Data' section
    if hasEntry(dDataSectObj, entryNameToSave)
        disp(['Entry ''', entryNameToSave, ''' already exists. Updating its value.']);
        entry = getEntry(dDataSectObj, entryNameToSave);
        entry.setValue(paramObj); % Update the value of the existing entry
    else
        disp(['Entry ''', entryNameToSave, ''' does not exist. Creating it.']);
        addEntry(dDataSectObj, entryNameToSave, paramObj); % Add a new entry
    end

    % *** IMPORTANT: Save the dictionary changes to the file permanently! ***
    dictObj.save();
    disp('Dictionary saved successfully with permanent changes.');

    % Close the dictionary object
    close(dictObj);
    disp('Dictionary object closed after saving.');

catch ME
    warning(['An error occurred while permanently saving to dictionary: ', ME.message]);
    if exist('dictObj', 'var') && isvalid(dictObj)
        close(dictObj); % Attempt to close dictionary if an error occurred after opening
    end
end