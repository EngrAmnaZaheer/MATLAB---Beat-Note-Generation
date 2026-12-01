% Discrete-time representation of two cosine signals and their product
clear; clc; close all;

fs = 1000;              % Sampling frequency (Hz)
f1 = 100;               % Frequency of signal 1 (Hz)
f2 = 50;                % Frequency of signal 2 (Hz)
n = 0:30;               % Sample indices (31 samples)

x = cos(2*pi*(f1/fs)*n);
y = cos(2*pi*(f2/fs)*n);
z = x .* y;             % Product (beat-note signal)

figure('Name','Discrete-Time Representation');
subplot(3,1,1);
stem(n,x,'filled'); grid on;
title('Signal 1: 100 Hz Cosine');
xlabel('Sample index (n)'); ylabel('Amplitude');

subplot(3,1,2);
stem(n,y,'filled'); grid on;
title('Signal 2: 50 Hz Cosine');
xlabel('Sample index (n)'); ylabel('Amplitude');

subplot(3,1,3);
stem(n,z,'filled'); grid on;
title('Beat Note: Product of Both Signals');
xlabel('Sample index (n)'); ylabel('Amplitude');
