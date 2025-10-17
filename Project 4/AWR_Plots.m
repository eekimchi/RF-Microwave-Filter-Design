
clc
clear
close all

% === mag ===
% col 1 freq
% col 2 S11
% col 3 S21
% col 4 S33
% col 5 S43
% col 6 S55
% col 7 S65
withu = readmatrix("Project4_WithU.txt");


% === phase ===
% col 1 freq
% col 2 S21
% col 3 S43
% col 4 S65
nou = readmatrix("Project4_NoU.txt");

withu(1,:) = [];
nou(1,:) = [];


nouHFSSnothick = readmatrix("S Parameter - Straight Transmission No Thickness.csv");
nouHFSSbthick = readmatrix("S Parameter - Straight Transmission Boundary Thickness.csv");
nouHFSSathick = readmatrix("S Parameter - Straight Transmission Actual Thickness.csv");

withuHFSSnothick = readmatrix("S Parameter - U-Shaped No Thickness.csv");
withuHFSSbthick = readmatrix("S Parameter - U-Shaped Boundary Thickness.csv");
withuHFSSathick = readmatrix("S Parameter - U-Shaped Actual Thickness.csv");

% frequency
f = 0.01:0.01:5;

%
figure(1)
plot(f, withuHFSSnothick(:,2), 'LineWidth', 3)
hold on
plot(f, withuHFSSnothick(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, withuHFSSbthick(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, withuHFSSbthick(:,3), 'LineWidth', 3, 'LineStyle', '-.')
hold on
plot(f, withuHFSSathick(:,2), 'LineWidth', 3)
hold on
plot(f, withuHFSSathick(:,3), 'LineWidth', 3, 'LineStyle', ':')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
ylim([-100, 0])
legend('U-Shaped S_{11} - Inf. Thin', 'U-Shaped S_{12} - Inf. Thin', 'U-Shaped S_{11} - 17.5μm', 'U-Shaped S_{12} - 17.5μm', 'U-Shaped S_{11} - 0.035mm', ...
    'U-Shaped S_{12} - 0.035mm', 'Location', 'bestoutside', 'FontSize', 16)

