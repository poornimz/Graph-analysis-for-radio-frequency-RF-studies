% Parameters for Single-Pass Gain vs. Pump Power plot
pump_power = 0:10:200;       % Pump power range (0 to 200 mW)
fiber_lengths = [0.5, 1.0, 2.0, 5.0];  % Fiber lengths (in meters)

subplot(2,1,1);
for L = fiber_lengths
    % Calculate gain at 1550 nm for each fiber length
    G = EDFASinglePassGain_Analytical(1550, L, pump_power, loss, false);  % Wavelength = 1550 nm
    plot(pump_power, G, 'DisplayName', [num2str(L) ' m']);  % Plot gain for each fiber length
    hold on;
end
title('Single-Pass Gain at 1550 nm Using Er-Doped Fiber (500 ppm)');
xlabel('Pump power (mW) at 976 nm');
ylabel('Single-Pass Gain (dB)');
legend;
grid on;
hold off;

% Parameters for Gain vs Wavelength plot
wavelengths = 1440:5:1620;  % Wavelength range
Pp_values = [50, 100, 150, 200];  % Pump powers to plot

subplot(2,1,2);
for p = Pp_values
    % Calculate gain over wavelengths for each pump power
    G = EDFASinglePassGain_Analytical(wavelengths, 2.0, p, loss, false);  % Fiber length = 2.0 m
    plot(wavelengths, G(1,:), 'DisplayName', ['P_p = ' num2str(p) ' mW']);  % Extract first row (gain at each pump power)
    hold on;
end
title('Gain vs Wavelength (Fiber Length = 2.0 m)');
xlabel('Wavelength (nm)');
ylabel('Gain (dB)');
legend;
grid on;
hold off;

% Function: EDFASinglePassGain_Analytical.m
function G = EDFASinglePassGain_Analytical(wl, L, Pp, loss, plotFlag)
    % Simplified model for EDFA gain calculation
    eta = 0.8; % Efficiency coefficient
    G = zeros(length(Pp), length(wl)); % Initialize gain matrix

    for i = 1:length(Pp)
        for j = 1:length(wl)
            % Calculate gain in dB (example formula)
            gain_dB = eta * Pp(i) * log(wl(j) / 980) / (L + loss);
            G(i, j) = gain_dB;
        end
    end

    % Plot results if requested
    if plotFlag
        figure;
        if length(L) > 1
            plot(Pp, G);
            xlabel('Pump Power (mW)');
            ylabel('Gain (dB)');
            title('EDFA Gain vs. Pump Power for Various Fiber Lengths');
            
            % Generate legend labels without arrayfun
            legendLabels = cellstr(num2str(L', 'L=%.1f m'));
            legend(legendLabels);
        else
            plot(wl, G);
            xlabel('Wavelength (nm)');
            ylabel('Gain (dB)');
            title('EDFA Gain vs. Wavelength for Various Pump Powers');
        end
    end
end
