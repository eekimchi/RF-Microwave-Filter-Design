% ECE 4733 Project 1 - Reading S-Parameter Files
% Elliot Kim

% RF Toolbox is required to run this file

% the basics
clc
clear
close all

% === STEP 1 ===
% Ask the user for the number of files to be cascaded

number = "How many S-Parameter .s2p files do you need to cascade? \n";
n = input(number);

% === STEP 2 ===
% Prompt user for files and load them into matrices

for count = 1:n

    [file] = uigetfile('*.s2p');    % only get .s2p files
    parameter(count) = sparameters(file);   % place the files in a matrix

    if n == 1   % if it is only 1 matrix, the system is already "cascaded"
        w = rfplot(parameter(1));
        legend("FontSize", 12, "Location", "best");        
        w(1).LineWidth = 3;
        w(2).LineWidth = 3;
        w(3).LineWidth = 3;
        w(4).LineWidth = 3;
    else
        z0 = parameter(1,count).Impedance;  % impedance for the .s2p
        freq = parameter(1,count).Frequencies;  % frequency for later

        % converts S-Parameters to ABCD-Parameters
        for matrixcount = 1:length(parameter(1,count).Parameters)
           abcd(:,:,matrixcount) = s2abcd((parameter(1,count).Parameters(:,:,matrixcount)),z0);
           totalABCD(:,:,matrixcount) = eye(2); % create an identity matrix for later
        end

        % places each array in a cell
        ABCD{count} = abcd;

        % Plot each S-parameter data
        figure(count)
        w = rfplot(parameter(count));
        legend("FontSize", 12, "Location", "best");
        w(1).LineWidth = 3;
        w(2).LineWidth = 3;
        w(3).LineWidth = 3;
        w(4).LineWidth = 3;
    end

end

% === STEP 3 ===
% setup multiplication loop
if n == 1
    ;
else
    count = length(ABCD);   % set variable to number of cells (.s2p files)
    counter = 1;    % set arbitrary counter to 1

    while counter <= count
        totalABCD = pagemtimes(totalABCD,ABCD{counter}); % continuous matrix multiplication
        counter = counter + 1;
    end

end

% === STEP 4 ===
% convert back to S-parameters & plot

if n == 1
    ;
else
    for matrixcount = 1:length(totalABCD)
        spara(:,:,matrixcount) = abcd2s((totalABCD(:,:,matrixcount)),z0);
    end
   
    % grab the data, frequency, and base impedance
    final = sparameters(spara,freq,z0);
    figure(n+1) % prevent overriding figures
    y = rfplot(final);   % plot the figure
    legend("FontSize", 12, "Location", "best");
    y(1).LineWidth = 3;
    y(2).LineWidth = 3;
    y(3).LineWidth = 3;
    y(4).LineWidth = 3;
    title("Cascaded S-Parameters")

end

