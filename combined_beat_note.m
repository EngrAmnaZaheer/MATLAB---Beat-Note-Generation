% MATLAB: Continuous-looking and discrete-time beat-note generation
clear; clc; close all;

%% Continuous-looking representation
fs = 1000;
Ts = 1/fs;
f1 = 100;
f2 = 50;
t = 0:Ts:2;

x = cos(2*pi*f1*t);
y = cos(2*pi*f2*t);
z = x .* y;

figure('Name','Continuous-Time Representation');
subplot(3,1,1); plot(t,x); grid on; title('Signal 1: 100 Hz'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(3,1,2); plot(t,y); grid on; title('Signal 2: 50 Hz'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(3,1,3); plot(t,z); grid on; title('Beat Note: x(t) times y(t)'); xlabel('Time (s)'); ylabel('Amplitude');

soundsc(z,fs);

%% Discrete-time representation
n = 0:30;
xd = cos(2*pi*(f1/fs)*n);
yd = cos(2*pi*(f2/fs)*n);
zd = xd .* yd;

figure('Name','Discrete-Time Representation');
subplot(3,1,1); stem(n,xd,'filled'); grid on; title('Signal 1: 100 Hz'); xlabel('Sample index (n)'); ylabel('Amplitude');
subplot(3,1,2); stem(n,yd,'filled'); grid on; title('Signal 2: 50 Hz'); xlabel('Sample index (n)'); ylabel('Amplitude');
subplot(3,1,3); stem(n,zd,'filled'); grid on; title('Beat Note: x[n] times y[n]'); xlabel('Sample index (n)'); ylabel('Amplitude');
