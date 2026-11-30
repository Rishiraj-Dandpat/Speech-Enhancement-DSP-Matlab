clc; 
clear; 
close all;

load('member2_data.mat');

f_low = 250;
f_high = 3200;
fc = f_high;

Wn = [f_low f_high] / (Fs / 2); 
fir_order = 150; 

b_fir = fir1(fir_order, Wn, 'bandpass');

figure('Name', 'Member 3: FIR Filter Frequency Response', 'NumberTitle', 'off');
freqz(b_fir, 1, 1024, Fs);
title('FIR Bandpass Filter Response (Order = 150, Passband = 250-3200 Hz)');


y_fir = conv(x_noisy, b_fir, 'same');


y_fir_loud = (y_fir / max(abs(y_fir))) * 0.95;

Y_fir_fft = abs(fft(y_fir)) / N;
Y_fir_half = Y_fir_fft(1:half_N);

audiowrite('enhanced_FIR_speech.wav', y_fir_loud, Fs);
disp('Playing FIR Enhanced Speech (Loud Voice, Zero Whistle!)...');
sound(y_fir_loud, Fs);


figure('Name', 'Member 3: FIR Filter Enhancement Results', 'NumberTitle', 'off');

subplot(2,2,1); 
plot(t, x_noisy, 'r'); 
title('Before: Noisy Speech (Time)'); 
xlabel('Time (s)');
grid on;


subplot(2,2,3); 
plot(t, y_fir_loud, 'g'); 
title('After: Loud FIR Enhanced Speech (Time)'); 
xlabel('Time (s)'); 
grid on;


subplot(2,2,2); 
plot(f_axis, X_noisy_half, 'r'); 
title('Before: Noisy Spectrum (FFT)'); 
xlabel('Freq (Hz)'); 
xlim([0 Fs/2]); 
grid on;


subplot(2,2,4); 
plot(f_axis, Y_fir_half, 'g'); 
title('After: FIR Spectrum (Whistle 100% Gone!)'); 
xlabel('Freq (Hz)'); 
xlim([0 Fs/2]); 
grid on;

save('member3_data.mat', 'x', 'x_noisy', 'y_fir', 'b_fir', 'fc', 'Wn', 'Fs', 't', 'N', 'f_axis', 'half_N', 'X_clean_half', 'X_noisy_half', 'Y_fir_half');