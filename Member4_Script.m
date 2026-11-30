clc;
clear; 
close all;

load('member3_data.mat');


iir_order = 6; 
[b_iir, a_iir] = butter(iir_order, Wn, 'bandpass');

figure('Name', 'Member 4: IIR Filter Frequency Response', 'NumberTitle', 'off');
freqz(b_iir, a_iir, 1024, Fs);
title('IIR Butterworth Bandpass Filter Response (Passband = 250-3200 Hz)');


y_iir = filter(b_iir, a_iir, x_noisy);

y_iir_loud = (y_iir / max(abs(y_iir))) * 0.95;

Y_iir_fft = abs(fft(y_iir)) / N;
Y_iir_half = Y_iir_fft(1:half_N);

audiowrite('enhanced_IIR_speech.wav', y_iir_loud, Fs);
disp('Playing IIR Enhanced Speech (Loud & Crystal Clear!)...');
sound(y_iir_loud, Fs);


figure('Name', 'Member 4: Z-Transform Pole-Zero Stability Plots', 'NumberTitle', 'off');
subplot(1,3,1); 
zplane(b_fir, 1);
title({'1. FIR Filter Z-Plane', 'All Poles at Origin -> ALWAYS STABLE'}); grid on;

subplot(1,3,2); 
zplane(b_iir, a_iir);
title({'2. IIR Filter Z-Plane', 'All Poles (X) Inside Circle -> STABLE'}); grid on;

[b_bad, a_bad] = butter(20, Wn, 'bandpass');
subplot(1,3,3); 
zplane(b_bad, a_bad);
title({'3. Extreme IIR (Order 20)', 'Poles Cross Unit Circle -> UNSTABLE!'}); grid on;


figure('Name', 'Member 4: IIR Filter Enhancement Results', 'NumberTitle', 'off');

subplot(2,1,1); 
plot(f_axis, X_noisy_half, 'r'); 
title('Before: Noisy Spectrum (FFT)'); 
xlim([0 Fs/2]); 
grid on;

subplot(2,1,2); 
plot(f_axis, Y_iir_half, 'm'); 
title('After: IIR Filtered Spectrum (Whistle Completely Erased!)'); 
xlabel('Frequency (Hz)'); 
xlim([0 Fs/2]); 
grid on;


save('member4_data.mat', 'x', 'x_noisy', 'y_fir', 'y_iir', 'b_fir', 'b_iir', 'a_iir', 'Fs', 't', 'N', 'f_axis', 'half_N', 'X_clean_half', 'X_noisy_half', 'Y_fir_half', 'Y_iir_half');