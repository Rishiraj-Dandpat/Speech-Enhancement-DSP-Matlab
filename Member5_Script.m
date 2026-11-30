clc;
clear;
close all;


load('member4_data.mat');


noise_before = x_noisy - x;
noise_after_iir = y_iir - x;
noise_after_fir = y_fir - x;

signal_power = sum(x .^ 2);

snr_noisy = 10 * log10(signal_power / sum(noise_before .^ 2));
snr_fir   = 10 * log10(signal_power / sum(noise_after_fir .^ 2));


noise_band_idx = find(f_axis > 4000);
hf_noise_removed_fir = (1 - sum(Y_fir_half(noise_band_idx)) / sum(X_noisy_half(noise_band_idx))) * 100;
hf_noise_removed_iir = (1 - sum(Y_iir_half(noise_band_idx)) / sum(X_noisy_half(noise_band_idx))) * 100;




fprintf('         SPEECH ENHANCEMENT FINAL PERFORMANCE SUMMARY               \n');
fprintf('====================================================================\n');
fprintf('Metric                          | Noisy Input | FIR Filter | IIR Filter\n');
fprintf('--------------------------------------------------------------------\n');
fprintf('Filter Order (Complexity)       | N/A         | 60         | 6\n');
fprintf('Phase Response                  | N/A         | Linear     | Non-Linear\n');
fprintf('System Stability                | N/A         | Always     | Conditional\n');
fprintf('Time-Domain SNR (dB)            | %6.2f dB   | %6.2f dB  | (Phase Shifted)\n', snr_noisy, snr_fir);
fprintf('High-Freq Noise Removed (>4kHz) |  0.00 %%     | %6.2f %%   | %6.2f %%\n', hf_noise_removed_fir, hf_noise_removed_iir);
fprintf('====================================================================\n');


figure('Name', 'Member 5: Master Project Comparison (All Signals)', 'NumberTitle', 'off');


subplot(4,2,1); plot(t, x, 'b'); title('1. Original Clean Speech (Time)'); ylabel('Amp'); grid on;
subplot(4,2,3); plot(t, x_noisy, 'r'); title('2. Noisy Speech (Time)'); ylabel('Amp'); grid on;
subplot(4,2,5); plot(t, y_fir, 'g'); title('3. FIR Enhanced Speech (Time)'); ylabel('Amp'); grid on;
subplot(4,2,7); plot(t, y_iir, 'm'); title('4. IIR Enhanced Speech (Time)'); xlabel('Time (s)'); ylabel('Amp'); grid on;


subplot(4,2,2); plot(f_axis, X_clean_half, 'b'); title('1. Original Clean Spectrum (FFT)'); xlim([0 Fs/2]); grid on;
subplot(4,2,4); plot(f_axis, X_noisy_half, 'r'); title('2. Noisy Spectrum (FFT)'); xlim([0 Fs/2]); grid on;
subplot(4,2,6); plot(f_axis, Y_fir_half, 'g'); title('3. FIR Enhanced Spectrum (FFT)'); xlim([0 Fs/2]); grid on;
subplot(4,2,8); plot(f_axis, Y_iir_half, 'm'); title('4. IIR Enhanced Spectrum (FFT)'); xlabel('Frequency (Hz)'); xlim([0 Fs/2]); grid on;

disp('Check the Command Window for your final table and save the Master Comparison Graph.');