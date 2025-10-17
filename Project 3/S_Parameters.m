
clc
clear
close all

f = 0.01e9:0.01e9:5e9;
w = 2.*pi.*f;

g1 = 17.1889;
g2 = 0.16776;
g3 = 21.2959;
g4 = 0.16776;
g5 = 17.1888;

delta = 0.1;

Z = 50;

R = 50;

L1 = 1.92899e-11;
C1 = 2.27975e-10;

L2 = 5.56247e-9;
C2 = 7.90588e-13;

L3 = 1.55698e-11;
C3 = 2.82446e-10;

L4 = 5.56247e-9;
C4 = 7.90588e-13;

L5 = 1.92900e-11;
C5 = 2.27974e-10;


% R0
for a = 1:length(f)
    abcd_r0(:,:,a) = [1, R; 
                     0, 1];
end

% L1
for a = 1:length(f)
    abcd_l1(:,:,a) = [1, 0; 
                     1/(1j*w(a)*L1), 1];
end

% C1
for a = 1:length(f)
    abcd_c1(:,:,a) = [1, 0; 
                     1j*w(a)*C1, 1];
end

% L2
for a = 1:length(f)
    abcd_l2(:,:,a) = [1, 1j*w(a)*L2; 
                     0, 1];
end

% C2
for a = 1:length(f)
    abcd_c2(:,:,a) = [1, 1/(1j*w(a)*C2); 
                     0, 1];
end

% L3
for a = 1:length(f)
    abcd_l3(:,:,a) = [1, 0; 
                     1/(1j*w(a)*L3), 1];
end

% C3
for a = 1:length(f)
    abcd_c3(:,:,a) = [1, 0; 
                     1j*w(a)*C3, 1];
end

% L4
for a = 1:length(f)
    abcd_l4(:,:,a) = [1, 1j*w(a)*L4; 
                     0, 1];
end

% C4
for a = 1:length(f)
    abcd_c4(:,:,a) = [1, 1/(1j*w(a)*C4); 
                     0, 1];
end

% L5
for a = 1:length(f)
    abcd_l5(:,:,a) = [1, 0; 
                     1/(1j*w(a)*L5), 1];
end

% C5
for a = 1:length(f)
    abcd_c5(:,:,a) = [1, 0; 
                     1j*w(a)*C5, 1];
end

% C5
for a = 1:length(f)
    abcd_c5(:,:,a) = [1, 0; 
                     1j*w(a)*C5, 1];
end

% R6
for a = 1:length(f)
    abcd_r6(:,:,a) = [1, 0; 
                     1/R, 1];
end

totalabcd = pagemtimes(abcd_r0,abcd_l1);
totalabcd = pagemtimes(totalabcd,abcd_c1);
totalabcd = pagemtimes(totalabcd,abcd_l2);
totalabcd = pagemtimes(totalabcd,abcd_c2);
totalabcd = pagemtimes(totalabcd,abcd_l3);
totalabcd = pagemtimes(totalabcd,abcd_c3);
totalabcd = pagemtimes(totalabcd,abcd_l4);
totalabcd = pagemtimes(totalabcd,abcd_c4);
totalabcd = pagemtimes(totalabcd,abcd_l5);
totalabcd = pagemtimes(totalabcd,abcd_c5);
totalabcd = pagemtimes(totalabcd,abcd_r6);

for a = 1:length(f)
    S(:,:,a) = abcd2s(totalabcd(:,:,a), R);
end

S11 = S(1,1,:);
S11 = squeeze(S11);
S12 = S(1,2,:);
S12 = squeeze(S12);
S21 = S(2,1,:);
S21 = squeeze(S21);
S22 = S(2,2,:);
S22 = squeeze(S22);

B = readmatrix("Project3_BPF.txt");

figure(1)
plot([B(:,1)' NaN B(:,1)' NaN B(:,1)' NaN B(:,1)'], [B(:,2)' NaN B(:,3)' NaN B(:,4)' NaN B(:,5)'], 'LineWidth', 3)
hold on
plot([B(:,1)' NaN B(:,1)' NaN B(:,1)' NaN B(:,1)'], [mag2db(abs(S11))' NaN mag2db(abs(S12))' NaN mag2db(abs(S21))' NaN mag2db(abs(S22))'], 'LineWidth', 3, 'LineStyle', '--')
title('S-Parameter Magnitude','FontSize', 20)
xlabel('Frequency, Hz','FontSize', 16)
ylabel('Magnitude, dB','FontSize', 16)
legend('AWR', 'MATLAB', 'Location', 'bestoutside', 'FontSize', 16)




