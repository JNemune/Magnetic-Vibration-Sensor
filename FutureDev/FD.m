clear; clc; close all;

% Time domain setup
t = 0:0.01:10;
Fs = 1 / (t(2) - t(1)); % Sampling frequency
L = length(t); % Signal length

% System parameters
zeta = 0.1;
omega_n = 5;
omega_d = omega_n * sqrt(1 - zeta ^ 2);
sigma = zeta * omega_n;

% Impulse response
h = omega_n / sqrt(1 - zeta ^ 2) .* exp(-sigma * t) .* sin(omega_d .* t);
h_cutoff = h .* (h > 0); % Half-wave rectified

% Apply Hanning window
w = hann(L)';
h_w = h .* w;
h_cutoff_w = h_cutoff .* w;

% FFT of signals
M = fft(h_w);
M_cutoff = fft(h_cutoff_w);

% Frequency axis
f = Fs * (0:(L / 2)) / L;

% Single-sided amplitude spectra
P1_h = abs(M / L);
P1_h = P1_h(1:L / 2 + 1);
P1_h(2:end - 1) = 2 * P1_h(2:end - 1);

P1_cut = abs(M_cutoff / L);
P1_cut = P1_cut(1:L / 2 + 1);
P1_cut(2:end - 1) = 2 * P1_cut(2:end - 1);

% Plot 1: Time-domain signals
figure;
plot(t, h, 'b', 'LineWidth', 1.5); hold on;
plot(t, h_cutoff, 'r', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Time-Domain Signals');
legend('h(t)', 'h_{cutoff}(t)');
grid on;

% Plot 2: FFT of h(t)
figure;
plot(f, P1_h, 'b', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|H(f)|');
title('FFT of h(t)');
grid on;

% Plot 3: FFT of h_{cutoff}(t)
figure;
plot(f, P1_cut, 'r', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|H_{cutoff}(f)|');
title('FFT of h_{cutoff}(t)');
grid on;
