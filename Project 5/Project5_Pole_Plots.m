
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


% % === TIME DOMAIN TUNING ===
% 
% % = TWO PORT =
% 
% % import HFSS
% 
% realS = readmatrix("Re S.csv");
% imaginaryS = readmatrix("Im S.csv");
% 
% frequency = realS(:,1);
% frequency = frequency.*(10^9);
% 
% realS = realS(:,2);
% imaginaryS = imaginaryS(:,2);
% 
% hfssS = realS + 1j.*imaginaryS;
% 
% % ideal
% f_sweep = 1.44e9:0.002e9:3.44e9;
% 
% s_params = protoSParams(2.44e9, 0.05, 2, f_sweep, 'BUTT', 10000);
% 
% S11 = s_params.Parameters(1,1,:);
% S11 = squeeze(S11);
% 
% time = -4e-9:0.1e-9:10e-9;
% 
% [t,g,ts,s] = getIDFT(2.44e9 ,f_sweep ,S11 ,100, time);
% 
% [hfsst,hfssg,hfssts,hfsss] = getIDFT(2.44e9 ,frequency ,hfssS ,100, time);
% 
% figure(3)
% plot(t, mag2db(abs(g)), 'LineWidth', 3)
% hold on
% plot(t, mag2db(abs(hfssg)), 'LineWidth', 3, 'LineStyle', ':')
% title("Time Domain Response of S_{11}", 'FontSize', 24)
% legend('Ideal', 'HFSS', 'Location', 'bestoutside', 'FontSize', 16)
% 

% = network analyzer plots =

hfss2pole = readmatrix("Tuned HFSS Two Pole Filter.csv");
hfss3pole = readmatrix("Tuned HFSS Three Pole Filter.csv");

fab2pole = readmatrix("2 Pole Filter.csv");
fab2pole = fab2pole(1:1001, :);
fab3pole = readmatrix("3 Pole Filter.csv");
fab3pole = fab3pole(1:1001, :);

% two pole 

f = hfss2pole(:,1);

figure(1)
plot(f, hfss2pole(:,2), 'LineWidth', 3)
hold on
plot(f, hfss2pole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, fab2pole(:,3), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, fab2pole(:,4), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-50, 0])
legend('HFSS S_{11}','HFSS S_{21}','Fabricated S_{11}','Fabricated S_{21}' ,'Location', 'bestoutside', 'FontSize', 16)

% three pole 

f = hfss3pole(:,1);

figure(2)
plot(f, hfss3pole(:,2), 'LineWidth', 3)
hold on
plot(f, hfss3pole(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, fab3pole(:,3), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, fab3pole(:,4), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([1.44, 3.44])
ylim([-70, 0])
legend('HFSS S_{11}','HFSS S_{21}','Fabricated S_{11}','Fabricated S_{21}' ,'Location', 'bestoutside', 'FontSize', 16)





