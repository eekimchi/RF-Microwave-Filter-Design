
clc
clear
close all

% twopole = readmatrix("Project5_TwoPole.txt");
% 
% threepole = readmatrix("Project5_ThreePole.txt");

f = 1.44:0.01:3.44;
 
% figure(1)
% plot(f, twopole(:,2), 'LineWidth', 3)
% hold on
% plot(f, twopole(:,3), 'LineWidth', 3, 'LineStyle', ':')
% hold on
% plot(f, twopole(:,4), 'LineWidth', 3, 'LineStyle', '--')
% hold on
% plot(f, twopole(:,5), 'LineWidth', 3, 'LineStyle', '-.')
% hold on
% plot(f, twopole(:,6), 'LineWidth', 3)
% hold on
% plot(f, twopole(:,7), 'LineWidth', 3, 'LineStyle', ':')
% title('S-Parameter Magnitude','FontSize', 20)
% xlabel('Frequency, GHz','FontSize', 16)
% ylabel('Magnitude, dB','FontSize', 16)
% xlim([1.44, 3.44])
% ylim([-125, 0])
% legend('Lumped Element S_{11}','BPFB in AWR S_{11}','Quarter-Wave TxLine S_{11}' ...
%     ,'Lumped Element S_{12}','BPFB in AWR S_{12}','Quarter-Wave TxLine S_{12}','Location', 'bestoutside', 'FontSize', 16)
% 
% figure(2)
% plot(f, threepole(:,2), 'LineWidth', 3)
% hold on
% plot(f, threepole(:,3), 'LineWidth', 3, 'LineStyle', ':')
% hold on
% plot(f, threepole(:,4), 'LineWidth', 3, 'LineStyle', '--')
% hold on
% plot(f, threepole(:,5), 'LineWidth', 3, 'LineStyle', '-.')
% hold on
% plot(f, threepole(:,6), 'LineWidth', 3)
% hold on
% plot(f, threepole(:,7), 'LineWidth', 3, 'LineStyle', ':')
% title('S-Parameter Magnitude','FontSize', 20)
% xlabel('Frequency, GHz','FontSize', 16)
% ylabel('Magnitude, dB','FontSize', 16)
% xlim([1.44, 3.44])
% ylim([-125, 0])
% legend('NBPFC in AWR S_{11}','Lumped Element S_{11}','Quarter-Wave TxLine S_{11}' ...
%     ,'NBPFC in AWR S_{12}','Lumped Element S_{12}','Quarter-Wave TxLine S_{12}','Location', 'bestoutside', 'FontSize', 16)


% === TIME DOMAIN TUNING ===

% = TWO PORT =

% import HFSS

hfss = readmatrix("S Parameter Plot 2.csv");

frequency = hfss(:,1).*1e9;
frequency = frequency';

realS = hfss(:,2);
imaginaryS = hfss(:,3);

hfssS = realS + 1j.*imaginaryS;

% ideal
f_sweep = 1.44e9:0.002e9:3.44e9;

s_params = protoSParams(2.44e9, 0.075, 3, f_sweep, 'C_RL', 5000, 20);

S11 = s_params.Parameters(1,1,:);
S11 = squeeze(S11);

time = -6e-9:0.1e-9:12e-9;

[t,g,ts,s] = getIDFT(2.44e9 ,f_sweep ,S11 ,100, time);

[hfsst,hfssg,hfssts,hfsss] = getIDFT(2.44e9 ,frequency ,hfssS ,100, time);

figure(3)
plot(t, mag2db(abs(g)), 'LineWidth', 3)
hold on
plot(t, mag2db(abs(hfssg)), 'LineWidth', 3, 'LineStyle', ':')
xlim([-6e-9, 12e-9])
xlabel("Time, s")
ylabel("Magnitude, dB")
title("Time Domain Response of S_{11}", 'FontSize', 24)
legend('Ideal', 'HFSS', 'Location', 'bestoutside', 'FontSize', 16)




% === AWR and HFSS Comparison ===

AWRtwopole = readmatrix("Project5_TwoPole_FullFilter.txt");
HFSStwopole = readmatrix("Two Pole HFSS S-Parameters.csv");

AWRthreepole = readmatrix("Project5_ThreePole_FullFilter.txt");
HFSSthreepole = readmatrix("Three Pole HFSS S-Parameters.csv");

f = 1.44:0.002:3.44;

figure(4)
plot(f, AWRtwopole(:,2), 'LineWidth', 3)
hold on
plot(f, AWRtwopole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, HFSStwopole(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, HFSStwopole(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('Two-Pole Filter S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-60, 0])
legend('AWR S_{11}','AWR S_{21}','HFSS S_{11}','HFSS S_{21}','Location', 'bestoutside', 'FontSize', 16)

figure(5)
plot(f, AWRthreepole(:,2), 'LineWidth', 3)
hold on
plot(f, AWRthreepole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, HFSSthreepole(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, HFSSthreepole(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('Three-Pole Filter S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-70, 0])
legend('AWR S_{11}','AWR S_{21}','HFSS S_{11}','HFSS S_{21}','Location', 'bestoutside', 'FontSize', 16)


% === Tuned Filter Comparison ===

tunedtwopole = readmatrix("Tuned HFSS Two Pole Filter.csv");
tunedthreepole = readmatrix("Tuned HFSS Three Pole Filter.csv");

figure(6)
plot(f, AWRtwopole(:,2), 'LineWidth', 3)
hold on
plot(f, AWRtwopole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, tunedtwopole(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, tunedtwopole(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('Two-Pole Filter S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-60, 0])
legend('AWR S_{11}','AWR S_{21}','HFSS S_{11}','HFSS S_{21}','Location', 'bestoutside', 'FontSize', 16)

figure(7)
plot(f, AWRthreepole(:,2), 'LineWidth', 3)
hold on
plot(f, AWRthreepole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, tunedthreepole(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, tunedthreepole(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('Three-Pole Filter S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-70, 0])
legend('AWR S_{11}','AWR S_{21}','HFSS S_{11}','HFSS S_{21}','Location', 'bestoutside', 'FontSize', 16)






