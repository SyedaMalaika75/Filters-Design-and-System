clc;
clear;
close all;

Fs = 1000;
Fc = 150;
Order = 4;

Wn = Fc/(Fs/2);

[b_lpf,a_lpf] = butter(Order,Wn,'low');
[b_hpf,a_hpf] = butter(Order,Wn,'high');

[H_lpf,f] = freqz(b_lpf,a_lpf,1024,Fs);
[H_hpf,~] = freqz(b_hpf,a_hpf,1024,Fs);

figure;

subplot(2,1,1);
plot(f,20*log10(abs(H_lpf)),'b','LineWidth',2);
hold on;
plot(f,20*log10(abs(H_hpf)),'r','LineWidth',2);

xlabel('Frequency');
ylabel('Magnitude');
title('Frequency Response');
legend('LPF','HPF');
grid on;

t = 0:1/Fs:1-1/Fs;

x = sin(2*pi*50*t) + 0.8*sin(2*pi*300*t);

y_lpf = filter(b_lpf,a_lpf,x);
y_hpf = filter(b_hpf,a_hpf,x);

subplot(2,1,2);
plot(t(1:300),x(1:300),'k');
hold on;
plot(t(1:300),y_lpf(1:300),'b');
plot(t(1:300),y_hpf(1:300),'r');

xlabel('Time');
ylabel('Amplitude');
title('Signal Filtering');
legend('Original','LPF','HPF');
grid on;
