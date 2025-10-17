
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
magnitude = readmatrix("S11S21 dB.txt");


% === phase ===
% col 1 freq
% col 2 S21
% col 3 S43
% col 4 S65
phase = readmatrix("S21 Phase.txt");

% frequency
f = 5:0.01:15;

%
figure(1)
plot(f, magnitude(:,2), 'LineWidth', 3)
hold on
plot(f, magnitude(:,3), 'LineWidth', 3)
hold on
plot(f, magnitude(:,4), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, magnitude(:,5), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, magnitude(:,6), 'LineWidth', 3, 'LineStyle', '-.')
hold on
plot(f, magnitude(:,7), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
legend('S_{11}', 'S_{21}', 'S_{33}', 'S_{43}', 'S_{55}', 'S_{65}', 'Location', 'bestoutside')

figure(2)
plot(f, phase(:,2), 'LineWidth', 3)
hold on
plot(f, phase(:,3), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, phase(:,4), 'LineWidth', 3,  'LineStyle', '-.')
title('S-Parameter Phase','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Phase, deg','FontSize', 16)
legend('S_{21}', 'S_{43}', 'S_{65}', 'Location', 'bestoutside')

