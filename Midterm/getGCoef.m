% Returns g-coefficients of desired filter in matrix
% ASSUMES BUTTERWORTH UNLESS OPTIONAL INPUTS ARE GIVEN
% Required Inputs:
%   n:      order of filter
% Optional Inputs (but still have to be in order)
%   type:   type of measurement for Chebyshev
%           RL = return loss, PR = passband ripple
%   ripple: max allowed ripple in return loss or passband (dB)
function g_coef = getGCoef(n,type,ripple)
    if nargin == 1 % Do Butterworth stuff
        g_coef = zeros(n+2,1);
        g_coef([1 end]) = 1; % set g_0 and g_n to 1
        g_coef(2:end-1) = 2*sin((2*(1:n) - 1)*pi./(2*n));
    elseif nargin == 3  % Do Chebyshev stuff
        g_coef = zeros(n+2,1);
        g_coef(1) = 1; % set g_0 to 1
        switch type % obtain epsilon value
            case 'RL'
                eps = sqrt(1/(10^(ripple/10) - 1));
            case 'PR'
                eps = sqrt(10^(ripple/10) - 1);
            otherwise
                error('getGCoef: Unrecognized ripple type');
        end 
        eta = sinh((1/n) * asinh(1/eps));
        g_coef(2) = (2/eta) * sin(pi/(2*n)); % find g_1
        for r = 1:n-1 % calculate the rest of the g values
            g_coef(r+2) = 4*sin((2*r-1)*pi/(2*n))*sin((2*r+1)*pi/...
                (2*n))/((eta^2 + sin(r*pi/n)^2) * g_coef(r+1));
        end
        if mod(n,2) == 1 % check even/odd-ness of n
            g_coef(n+2) = 1; % n is odd
        else % n is even
            g_coef(n+2) = (eps + sqrt(1+eps^2))^2;
        end
    else
        error('getGCoef: unrecognized number of inputs');
    end
end