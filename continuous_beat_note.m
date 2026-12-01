% Continuous-looking representation of two cosine signals and their product
clear; clc; close all;

fs = 1000;              % Sampling frequency (Hz)
Ts = 1/fs;              % Sampling interval (seconds)
f1 = 100;               % Frequency of signal 1 (Hz)
f2 = 50;                % Frequency of signal 2 (Hz)
t = 0:Ts:2;             % Time vector (0 to 2 seconds)

x = cos(2*pi*f1*t);
y = cos(2*pi*f2*t);
z = x .* y;             % Product (beat-note signal)

figure('Name','Continuous-Time Representation');
subplot(3,1,1);
plot(t,x); grid on;
title('Signal 1: 100 Hz Cosine');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,2);
plot(t,y); grid on;
title('Signal 2: 50 Hz Cosine');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,3);
plot(t,z); grid on;
title('Beat Note: Product of Both Signals');
xlabel('Time (s)'); ylabel('Amplitude');

soundsc(z,fs);          % Play the normalized product signal
