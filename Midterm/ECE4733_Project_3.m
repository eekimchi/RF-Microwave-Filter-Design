% ECE 4733 Project 3
% Elliot Kim

clc
clear
close all

% Prompt for Butterworth or Chebyshev
type = ("What type of filter did you want to select? \n" + ...
    "1 for Butterworth or 2 for Chebyshev. \n");
type = input(type);

% Case for when it's a Butterworth
if type == 1
    % selectivity - defaulted to 2
    S = 2;

    % number of prototype coefficients
    n = ("How many prototype coeffcients is desired? \n");
    n = input(n);

    % table creation
    for a = 1:n
        for r = 1:a
            g(1,1) = ("Order");
            g(1,r+1) = ("g"+r);
            g(1,n+2) = ("g"+(n+1));
            g(a+1,1) = a; % column for n
            g(a+1,r+1) = 2*sin((((2*r)-1)*pi)/(2*a));
            g(a+1,(r+2)) = 1;
        end
    end

    % prompt for user's filter order desire
    order = ("What order filter (N) were you wanting? \n");
    order = input(order);

    fprintf("Here are the g coefficients with g_0 = 1 \n")
    g(order+1,:)

% This is if there are bandwidth requirements
%     % passband and stopband requirements
%     Lr = ("What is the passband in dB? \n");
%     Lr = input(Lr);
%     La = ("What is the stopband in dB? \n");
%     La = input(La);
% 
%     n = (Lr + La)/(20*log(S));
%     % raise n to the next highest integer if it has decimals
%     n = ceil(n);

% Case for when it's a Chebychev
elseif type == 2

    % ripple of the filter
    ripple = ("What is the ripple of the filter in dB? \n");
    ripple = input(ripple);


    if ripple < 3
        % epsilon value from the ripple
        epsilon = sqrt(10^(ripple/10)-1);
    elseif ripple >= 3
        epsilon = sqrt(10^(-ripple/10)/(1-10^(-ripple/10)));
    end

    % number of prototype coefficients
    n = ("How many prototype coeffcients is desired? \n");
    n = input(n);

    % table creation
    for a = 1:n
        for r = 1:a
            % eta value for each order
            eta = sinh((1/a)*asinh(1/epsilon)); 
            g(1,1) = ("Order");
            g(1,r+1) = ("g"+r);
            g(1,n+2) = ("g"+(a+2));            
            % column for n
            g(a+1,1) = a;           
            % calculate the g coefficients
            g(a+1,1+1) = (2/eta)*sin(pi/(2*a));
            % numerator's numerator
            g(a+1,(r+2)) = 4*sin(((2*r-1)*pi)/((2*a)))*sin(((2*r+1)*pi)/((2*a)));
            % numerator's numerator divided by numerator's denominator
            g(a+1,(r+2)) = str2double(g(a+1,(r+2)))/(eta^2 + (sin((r*pi)/a))^2);
            % denominator
            g(a+1,(r+2)) = str2double(g(a+1,(r+2)))/str2double(g(a+1,r+1));
        % conditions for even and odd orders
        for b = 1:numel(a)
            % even orders
            if rem(a(b),2) == 0 
                g(a+1,a+2) = (epsilon + sqrt(1 + epsilon^2))^2;
            % odd orders
            else
                g(a+1,a+2) = 1;         
            end
        end
        end

    end 

    order = ("What order filter (N) were you wanting? \n");
    order = input(order);

    fprintf("Here are the g coefficients with g_0 = 1 \n")
    g(order+1,:)

end
