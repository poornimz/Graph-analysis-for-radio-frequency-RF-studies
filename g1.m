% Constants
EbN0_dB = 4.4;           % Eb/N0 in dB
M_dB = 12;               % Link margin in dB
lambda = 0.005;          % Wavelength in meters (corresponds to 60 GHz)
Rb = 10e6;               % Information data rate in bps (10 Mbps)

% Convert dB values to linear scale
EbN0 = 10^(EbN0_dB/10);
M = 10^(M_dB/10);

% Range of antenna radius values
R_values = logspace(-2, 0.7, 100); % From 0.01 to ~5 meters

% Power levels in watts
Pt_values = [0.1, 5, 10, 20, 100];

% Pre-allocate matrix for communication distance (r) values
r_values = zeros(length(R_values), length(Pt_values));

% Calculate communication distance for each R and Pt combination
for i = 1:length(Pt_values)
    r_values(:, i) = calc_r(R_values, Pt_values(i), lambda, EbN0_dB, Rb, M_dB);
end

% Plotting
figure;
hold on;
for i = 1:length(Pt_values)
    plot(R_values, r_values(:, i), 'DisplayName', sprintf('Pt = %.1f W', Pt_values(i)));
end
xlabel('Antenna Radius (m)');
ylabel('Communication Distance (km)');
legend('Location', 'best');
grid on;
hold off;

% Function to calculate communication distance r
function r = calc_r(R, Pt, lambda, EbN0_dB, Rb, M_dB)
    % Convert Pt to dB
    Pt_dB = 10*log10(Pt);
    
    % Rearranged link budget equation
    r = 10.^((Pt_dB + 40*log10(R) - 20*log10(lambda) + 194.5 - EbN0_dB - 10*log10(Rb) - M_dB) / 20);
end
