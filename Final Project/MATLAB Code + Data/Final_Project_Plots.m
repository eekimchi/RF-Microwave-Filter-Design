
clc
clear
close all

% === These are just plots comparing responses ===

awr = readmatrix("AWR S-Parameters Base Case.txt");
base = readmatrix("S-Parameters Base Case.csv");
mini = readmatrix("S-Parameters Miniaturized.csv");
base_long = readmatrix("S-Parameters Large Sweep - Base Case.csv");
mini_long = readmatrix("S-Parameters Large Sweep - Miniaturized.csv");

% Comparison of AWR to HFSS - base case

f = base(:,1);

figure(1)
plot(f, awr(:,2), 'LineWidth', 3)
hold on
plot(f, awr(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, base(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, base(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('Base Case S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-35, 0])
legend('AWR S_{11}','AWR S_{21}','HFSS S_{11}','HFSS S_{21}','Location', 'bestoutside', 'FontSize', 16)

% Comparison of Base Case and Miniaturization

f = base(:,1);

figure(2)
plot(f, base(:,2), 'LineWidth', 3)
hold on
plot(f, base(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, mini(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, mini(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-35, 0])
legend('Base Case S_{11}','Base Case S_{21}','Miniaturized S_{11}','Miniaturized S_{21}','Location', 'bestoutside', 'FontSize', 16)

% Comparison of Base Case and Miniaturization over a larger sweep

f = base_long(:,1);

figure(3)
plot(f, base_long(:,2), 'LineWidth', 3)
hold on
plot(f, base_long(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, mini_long(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, mini_long(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 4.6])
ylim([-70, 0])
legend('Base Case S_{11}','Base Case S_{21}','Miniaturized S_{11}','Miniaturized S_{21}','Location', 'bestoutside', 'FontSize', 16)

% === Different Loaded Capacitor Values

old = readmatrix("S-Parameters Old Z0.csv");
new = readmatrix("S-Parameters New Z0.csv");
mean = readmatrix("S-Parameters RMS Z0.csv");
actual = readmatrix("S-Parameters Actual Capacitors.csv");

% Old Z Values
f = old(:,1);

figure(4)
plot(f, old(:,2), 'LineWidth', 3)
hold on
plot(f, old(:,3), 'LineWidth', 3, 'LineStyle', ':')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-60, 0])
legend('S_{11}','S_{21}','Location', 'bestoutside', 'FontSize', 16)

% New Z Values
f = new(:,1);

figure(5)
plot(f, new(:,2), 'LineWidth', 3)
hold on
plot(f, new(:,3), 'LineWidth', 3, 'LineStyle', ':')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-60, 0])
legend('S_{11}','S_{21}','Location', 'bestoutside', 'FontSize', 16)

% Mean Z Values
f = mean(:,1);

figure(6)
plot(f, mean(:,2), 'LineWidth', 3)
hold on
plot(f, mean(:,3), 'LineWidth', 3, 'LineStyle', ':')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-60, 0])
legend('S_{11}','S_{21}','Location', 'bestoutside', 'FontSize', 16)

% Actual Z Values
f = actual(:,1);

figure(7)
plot(f, actual(:,2), 'LineWidth', 3)
hold on
plot(f, actual(:,3), 'LineWidth', 3, 'LineStyle', ':')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-60, 0])
legend('S_{11}','S_{21}','Location', 'bestoutside', 'FontSize', 16)


% === Fabricated Portion ===

fab_mini = readmatrix("Miniaturized.csv");
fab_mini = fab_mini(1:1001, :); % for some reason the last line is NaN
fab_mini_long = readmatrix("Miniaturized Large Sweep.csv");
fab_mini_long = fab_mini_long(1:951, :);

% smaller sweep
f = mini(:,1);

figure(8)
plot(f, mini(:,2), 'LineWidth', 3)
hold on
plot(f, mini(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, fab_mini(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, fab_mini(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-50, 0])
legend('Simulated S_{11}','Simulated S_{21}','Fabricated S_{11}','Fabricated S_{21}','Location', 'bestoutside', 'FontSize', 16)

figure(9)
plot(f, mini(:,2), 'LineWidth', 3)
hold on
plot(f, mini(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, fab_mini(:,4), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, fab_mini(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 1.2])
ylim([-50, 0])
legend('Simulated S_{11}','Simulated S_{21}','Fabricated S_{22}','Fabricated S_{21}','Location', 'bestoutside', 'FontSize', 16)


% larger sweep
f = mini_long(:,1);

figure(10)
plot(f, mini_long(:,2), 'LineWidth', 3)
hold on
plot(f, mini_long(:,3), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, fab_mini_long(:,2), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, fab_mini_long(:,3), 'LineWidth', 3, 'LineStyle', '-.')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, GHz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
xlim([0.8, 4.6])
ylim([-110, 0])
legend('Simulated S_{11}','Simulated S_{21}','Fabricated S_{11}','Fabricated S_{21}','Location', 'bestoutside', 'FontSize', 16)




