clc;
clear; 
close all;

load('member1_data.mat');


f_noise1 = 6000; 
f_noise2 = 7500; 

t_col = t(:);

sin_noise = 0.12 * sin(2*pi*f_noise1*t_col) + 0.10 * sin(2*pi*f_noise2*t_col);
white_noise = 0.004 * randn(size(x)); 

total_noise = sin_noise + white_noise;
x_noisy = x + total_noise;


x_noisy_play = (x_noisy / max(abs(x_noisy))) * 0.9;
audiowrite('noisy_speech.wav', x_noisy_play, Fs);


disp('Playing Noisy Speech...');
sound(x_noisy_play, Fs);


X_clean_fft = abs(fft(x)) / N;
X_noisy_fft = abs(fft(x_noisy)) / N;

half_N = floor(N/2);
f_axis = (0:half_N-1) * (Fs / N);
X_clean_half = X_clean_fft(1:half_N);
X_noisy_half = X_noisy_fft(1:half_N);


figure('Name', 'Member 2: Time & Frequency Domain (FFT) Analysis', 'NumberTitle', 'off');


subplot(2,2,1); 
plot(t, x, 'b'); 
title('1. Clean Speech (Time)'); 
xlabel('Time (s)'); 
ylabel('Amp'); 
grid on;

subplot(2,2,3); 
plot(t, x_noisy, 'r');
title('2. Noisy Speech (Time)'); 
xlabel('Time (s)'); 
ylabel('Amp'); 
grid on;


subplot(2,2,2); 
plot(f_axis, X_clean_half, 'b'); 
title('3. Clean Spectrum (FFT)'); 
xlabel('Freq (Hz)'); 
xlim([0 Fs/2]); 
grid on;


subplot(2,2,4); 
plot(f_axis, X_noisy_half, 'r'); 
title('4. Noisy Spectrum (Whistles at 6000 & 7500 Hz)'); 
xlabel('Freq (Hz)'); 
xlim([0 Fs/2]); 
grid on;

save('member2_data.mat', 'x', 'x_noisy', 'total_noise', 'Fs', 't', 'N', 'f_axis', 'half_N', 'X_clean_half', 'X_noisy_half');