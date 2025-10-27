% --- MATLAB RADAR VISUALIZATION ---
clc; clear; close all;

% --- Set up serial connection ---
% ⚠️ Change COM3 to your actual port
arduino = serialport("COM3", 9600);
configureTerminator(arduino, "LF"); % matches Arduino println()

% --- Set up polar plot ---
figure('Color', 'k');
ax = polaraxes;
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
ax.RLim = [0 40]; % 0 to 40 cm range
ax.GridColor = [0 1 0];
ax.Color = 'k';
hold on;

hLine = polarplot(ax, 0, 0, 'r.', 'MarkerSize', 15);

% --- Live reading loop ---
disp("Starting radar visualization... Press Ctrl+C to stop.");

while true
    if arduino.NumBytesAvailable > 0
        % Read a line and split it
        dataLine = readline(arduino);
        parts = split(strtrim(dataLine), ",");
        if numel(parts) == 2
            angle = str2double(parts(1));
            distance = str2double(parts(2));

            % Convert angle to radians (MATLAB uses radians)
            theta = deg2rad(angle);

            % Update radar point
            set(hLine, 'ThetaData', theta, 'RData', distance);
            drawnow limitrate;
        end
    end
end
