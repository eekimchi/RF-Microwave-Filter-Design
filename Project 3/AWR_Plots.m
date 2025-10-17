
clc
clear
close all

% S = readmatrix("Project3_LPF.txt");

% %
% figure(1)
% plot(S(:,1)', S(:,2), 'LineWidth', 3)
% hold on
% plot(S(:,1)', S(:,3), 'LineWidth', 3)
% hold on
% plot(S(:,1)', S(:,4), 'LineWidth', 3, 'LineStyle', '--')
% hold on
% plot(S(:,1)', S(:,5), 'LineWidth', 3, 'LineStyle', '--')
% title('S-Parameter Magnitude','FontSize', 20)
% xlabel('Frequency, Hz','FontSize', 16)
% ylabel('Magnitude, dB','FontSize', 16)
% legend('S_{11}', 'S_{12}', 'S_{21}', 'S_{22}', 'Location', 'bestoutside', 'FontSize', 16)

S = readmatrix("Project3_BPF.txt");

figure(1)
plot(S(:,1)', S(:,2), 'LineWidth', 3)
hold on
plot(S(:,1)', S(:,3), 'LineWidth', 3)
hold on
plot(S(:,1)', S(:,4), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(S(:,1)', S(:,5), 'LineWidth', 3, 'LineStyle', '--')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, Hz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
legend('S_{11}', 'S_{12}', 'S_{21}', 'S_{22}', 'Location', 'bestoutside', 'FontSize', 16)


