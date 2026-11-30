Fs = 16000;
recObj = audiorecorder(Fs, 16, 1); 

disp('Get ready... The recording will start when you press ENTER.');
pause; 

disp('RECORDING NOW (Speak for 4 seconds)...');
recordblocking(recObj, 4);

disp('Recording finished!');

my_voice = getaudiodata(recObj); 

audiowrite('clean_speech.wav', my_voice, Fs);
disp('File saved successfully as clean_speech.wav');

sound(my_voice, Fs);