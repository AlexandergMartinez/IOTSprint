% ==========================================
% Environmental Sensor Data Update
% ==========================================

% Source channel: ESP32 sensor data
readChId = 12397;

% Destination channel
writeChId = 3472571;

% Write API key for destination channel
writeKey = 'YS446MC106ZKENW7';


% ------------------------------------------
% Read the most recent 20 measurements
% ------------------------------------------

[data,time] = thingSpeakRead(readChId, ...
    'Fields',[1,2,3,4,5,6], ...
    'NumPoints',20);


% ------------------------------------------
% Separate the six fields
% ------------------------------------------

temperature = data(:,1);
humidity = data(:,2);
airPressure = data(:,3);
voltage = data(:,4);
particleCount = data(:,5);
co2 = data(:,6);


% ------------------------------------------
% Write all six measurements
% to the destination channel
% ------------------------------------------

thingSpeakWrite(writeChId, ...
    [temperature,humidity,airPressure,voltage,particleCount,co2], ...
    'Fields',[1,2,3,4,5,6], ...
    'TimeStamps',time, ...
    'WriteKey',writeKey);


% Display status
fprintf('Environmental data updated successfully.\n');
