% ==========================================
% Environmental Sensor Dashboard
% ==========================================

channelID = 3472571;

% Read the six fields
[data,time] = thingSpeakRead(channelID, ...
    'Fields',[1,2,3,4,5,6], ...
    'NumPoints',20);

% Separate the fields
temperature = data(:,1);
humidity = data(:,2);
airPressure = data(:,3);
voltage = data(:,4);
particleCount = data(:,5);
co2 = data(:,6);


% Create 3 x 2 dashboard
tiledlayout(3,2);


% ------------------------------------------
% Temperature
% ------------------------------------------

nexttile

plot(time,temperature,'-o','LineWidth',1.5);
grid on;

title('Temperature');
xlabel('Time');
ylabel('Temperature (°F)');


% ------------------------------------------
% Humidity
% ------------------------------------------

nexttile

plot(time,humidity,'-o','LineWidth',1.5);
grid on;

title('Humidity');
xlabel('Time');
ylabel('Humidity (%)');


% ------------------------------------------
% Air Pressure
% ------------------------------------------

nexttile

plot(time,airPressure,'-o','LineWidth',1.5);
grid on;

title('Air Pressure');
xlabel('Time');
ylabel('Air Pressure (hPa)');


% ------------------------------------------
% Power Rail Voltage
% ------------------------------------------

nexttile

plot(time,voltage,'-o','LineWidth',1.5);
grid on;

title('Power Rail Voltage');
xlabel('Time');
ylabel('Voltage (V)');


% ------------------------------------------
% Particle Count
% ------------------------------------------

nexttile

plot(time,particleCount,'-o','LineWidth',1.5);
grid on;

title('Particle Count');
xlabel('Time');
ylabel('Particle Count');


% ------------------------------------------
% CO2 Concentration
% ------------------------------------------

nexttile

plot(time,co2,'-o','LineWidth',1.5);
grid on;

title('CO2 Concentration');
xlabel('Time');
ylabel('CO2 (ppm)');
