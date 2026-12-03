% Given constants
Eb_N0 = 4.4; % dB
Pt_dB = 13; % dBW (20 W)
M_dB = 12; % dB
lambda = 0.005; % meters
distances = linspace(1000, 10000, 100); % Communication distances in meters
R_values = [0.3, 0.4, 0.5, 0.6]; % Antenna radii in meters

% Pre-allocate matrix for data rates
Rb_values = zeros(length(R_values), length(distances));

% Calculate data rate for each distance and antenna radius
for i = 1:length(R_values)
    R = R_values(i);
    for j = 1:length(distances)
        r = distances(j);
        Rb_values(i, j) = Pt_dB + 40*log10(R) - 20*log10(r) - 20*log10(lambda) + 194.5 - Eb_N0 - M_dB;
    end
end

% Plot results
figure;
hold on;
for i = 1:length(R_values)
    plot(distances, Rb_values(i, :), 'DisplayName', sprintf('R = %.1f m', R_values(i)));
end
xlabel('Communication Distance (m)');
ylabel('Data Rate (dB)');
legend('Location', 'best'); % Specify location to avoid potential issues
grid on;
title('Distance vs. Data Rate for Various Antenna Radii');
hold off;
