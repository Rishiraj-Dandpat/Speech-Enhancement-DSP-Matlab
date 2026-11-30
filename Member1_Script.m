clc; 
clear;
close all;


if isfile('clean_speech.wav')
    [x_raw, Fs_raw] = audioread('clean_speech.wav');
    x_raw = mean(x_raw, 2); 
    
    x_raw = x_raw - mean(x_raw);
    
    if Fs_raw > 24000
        x = x_raw(1:2:end);
        Fs = Fs_raw / 2;
    else
        x = x_raw;
        Fs = Fs_raw;
    end

    x = (x / max(abs(x))) * 0.9;
    disp(['Loaded and boosted custom clean_speech.wav! Working Fs = ', num2str(Fs), ' Hz']);
else
    load mtlb;
    Fs = 16000;
    x = interp1(1:length(mtlb), mtlb, linspace(1, length(mtlb), round(length(mtlb)*Fs/7418)))';
    x = (x / max(abs(x))) * 0.9;
    audiowrite('clean_speech.wav', x, Fs);
end


N = length(x);
t = (0:N-1) / Fs;


disp('Playing Boosted Clean Speech');
sound(x, Fs);
pause(length(x)/Fs + 0.5);


downsample_factor = 6;
x_down = x(1:downsample_factor:end);
Fs_down = Fs / downsample_factor;
t_down = (0:length(x_down)-1) / Fs_down;

audiowrite('downsampled_speech.wav', x_down, round(Fs_down));
disp('Playing Downsampled Speech...');
sound(x_down, Fs_down);


figure('Name', 'Member 1: Time Domain & Sampling', 'NumberTitle', 'off');
subplot(2,1,1); plot(t, x, 'b');
title(['Boosted Clean Speech in Time Domain (Fs = ', num2str(Fs), ' Hz)']);
xlabel('Time (Seconds)'); ylabel('Amplitude'); ylim([-1 1]); grid on;


subplot(2,1,2); plot(t_down, x_down, 'r');
title(['Downsampled Speech (Fs = ', num2str(round(Fs_down)), ' Hz) - Aliasing Demo']);
xlabel('Time (Seconds)'); ylabel('Amplitude'); ylim([-1 1]); grid on;


save('member1_data.mat', 'x', 'Fs', 't', 'N');