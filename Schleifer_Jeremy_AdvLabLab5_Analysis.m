%% Get data
DATA200Hz = readmatrix("C:\Users\jerem\OneDrive\Documents\Lab5_200Hz.csv");
DATA700Hz = readmatrix("C:\Users\jerem\OneDrive\Documents\Lab5_700Hz.csv");
DATA50Hz = readmatrix("C:\Users\jerem\OneDrive\Documents\Lab5_50Hz.csv");
%% Organize data
Vout50Hz = DATA50Hz(1:2:end);
time50Hz = DATA50Hz(2:2:end);
Vout200Hz = DATA200Hz(1:2:end);
time200Hz = DATA200Hz(2:2:end);
Vout700Hz = DATA700Hz(1:2:end);
time700Hz = DATA700Hz(2:2:end);
%% Normalize data
Vout50Hz = 5.*Vout50Hz./1023;
time50Hz = (time50Hz - time50Hz(1))/1000;
Vout200Hz =5.*Vout200Hz./1023;
Vout700Hz = 5.*Vout700Hz./1023;
time200Hz = (time200Hz - time200Hz(1))/1000;
time700Hz = (time700Hz - time700Hz(1))/1000;

%% FFT the data
dt50Hz = zeros(length(time50Hz)-1,1);
dt200Hz = zeros(length(time200Hz)-1,1);
dt700Hz = zeros(length(time700Hz)-1,1);

for kk = 1:length(time50Hz)-1
    dt50Hz(kk) = time50Hz(kk+1) - time50Hz(kk);
end
for ii = 1:length(time200Hz)-1
    dt200Hz(ii) = time200Hz(ii+1) - time200Hz(ii);
end
for jj = 1:length(time700Hz)-1
    dt700Hz(jj) = time700Hz(jj+1) - time700Hz(jj);
end
Vout50HzFFT = fftshift(fft(Vout50Hz));
Vout200HzFFT = fftshift(fft(Vout200Hz));
Vout700HzFFT = fftshift(fft(Vout700Hz));
w50Hz = 2*pi.*(1:length(time50Hz))./mean(dt50Hz(:))./(max(time50Hz));
w200Hz = 2*pi.*(1:length(time200Hz(1:length(time200Hz))))./mean(dt200Hz(:))./(max(time200Hz));
w700Hz = 2*pi.*(1:length(time700Hz(1:length(time700Hz))))./mean(dt700Hz(:))./(max(time700Hz));
%w50Hz = fftshift(w50Hz);
%w200Hz = fftshift(w200Hz);
%w700Hz = fftshift(w700Hz);

figure
clf;
hold on
plot(w50Hz,abs(Vout50HzFFT(2:length(Vout50HzFFT))));

plot(w200Hz,abs(Vout200HzFFT));

plot(w700Hz,abs(Vout700HzFFT));
 
legend("50 Hz","200Hz","700Hz")
hold off
w0 = 1/(1e-4*22);
