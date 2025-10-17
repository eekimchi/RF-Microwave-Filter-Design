% ECE 4733 Project 2
% Elliot Kim

% the basics
clc
clear
close all

% Ask the user for the frequency sweep
startf = "What is the starting frequency in GHz of the sweep? \n";
startf = input(startf)*(1e9);

endf = "What is the ending frequency in GHz of the sweep? \n";
endf = input(endf)*(1e9);

stepf = "What is the step size of the frequency sweep in GHz? \n";
stepf = input(stepf)*(1e9);

f = startf:stepf:endf;

w = 2.*pi.*f;

% Individual inductor value
inductor = "What is the individual inductor values in nH? \n";
inductor = input(inductor)*(1e-9);

% convert into ABCD parameters
for a = 1:length(f)
    abcd_l(:,:,a) = [1, 1j*w(a)*inductor; 
                     0, 1];
end

% individual capacitor value
capacitor = "What is the individual capacitor values in pF? \n";
capacitor = input(capacitor)*(1e-12);

% convert into ABCD parameters

for a = 1:length(f)
    abcd_c(:,:,a) = [1, 0;
                     1j*w(a)*capacitor, 1];
end

% multiply the two abcd parameters
% abcd parameters for the LC component
abcd = pagemtimes(abcd_l,abcd_c);
 

% number of segments
n = "How many total segments are there? \n";
n = input(n);

% multiply abcd parameters by itself n times
b = 1;
abcdtotal = abcd;
while b < n
    abcdtotal = pagemtimes(abcdtotal,abcd);
    b = b+1;
end

% convert abcd to S-parameters
z0 = 50;

for a = 1:length(f)
    S(:,:,a) = abcd2s(abcdtotal(:,:,a), z0);
end

S21 = S(2,1,:);
S21 = squeeze(S21);

phase = readmatrix("S21 Phase.txt");

figure(1)
plot(f, rad2deg(angle(S21)), 'LineWidth', 3)
hold on
plot(f, phase(:,2), 'LineWidth', 3, 'LineStyle', ':')
hold on
plot(f, phase(:,3), 'LineWidth', 3, 'LineStyle', '--')
hold on
plot(f, phase(:,4), 'LineWidth', 3,  'LineStyle', '-.')
title('S-Parameter Phase','FontSize', 20)
xlabel('Frequency','FontSize', 16)
ylabel('Phase, deg','FontSize', 16)
legend('S_{MATLAB}', 'S_{21}', 'S_{43}', 'S_{65}', 'Location', 'bestoutside')






