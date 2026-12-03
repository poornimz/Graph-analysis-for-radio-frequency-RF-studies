% Given constants
Eb_N0 = 4.4; % dB
M = 12; % dB
lambda = 0.005; % meters
R = 0.4; % Antenna radius in meters
distances = [5000, 6000, 7000, 8000]; % Distances in km
Pt_min = 0; % Minimum power in dBW
Pt_max = 40; % Maximum power in dBW
Pt_values = linspace(Pt_min, Pt_max, 100); % Power values in dBW

% Pre-allocate
Rb_values = zeros(length(distances), length(Pt_values));

% Calculate data rate for each Pt and r
for i = 1:length(distances)
    r = distances(i) * 1000; % Convert km to meters
    for j = 1:length(Pt_values)
        Pt = Pt_values(j);
        Rb_values(i, j) = Pt + 40*log10(R) - 20*log10(r) - 20*log10(lambda) + 194.5 - Eb_N0 - M;
    end
end

% Plot results
figure;
hold on;
for i = 1:length(distances)
    plot(Pt_values, Rb_values(i, :), 'DisplayName', sprintf('r = %d km', distances(i)));
end
xlabel('Power (dBW)');
ylabel('Data Rate (dB)');
legend;
grid on;
title('Data Rate vs. Power for Various Communication Distances');
hold off;
