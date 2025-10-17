% Returns complex S-parameters of desired filter in S-parameter object.
% Band pass filters only.
% ASSUMES 50 OHM SYSTEM IMPEDANCE
% Required Inputs:
%   f0:     center frequency of filter (Hertz)
%   FBW:    fractional bandwidth of filter (expressed as a decimal)
%   n:      order of filter
%   fSweep: array of frequency points to sweep over
%   type:   type of filter
%               BUTT = Butterworth
%               C_RL = Chebyshev, Return Loss Specified
%               C_PR = Chebyshev, Passband Ripple Specified
% Optional Inputs (but still have to be in order)
%   Qu:     unloaded Q of the various resonators of the filter. Can be an
%           array of length n or a single value for all the resonators
function s_params = protoSParams(f0,FBW,n,fSweep,type,Qu,ripple)
    if nargin < 5
        error('protoSParams: "f0", "FBW", "n", "fSweep", and "type" are  all required inputs');
    end
    if nargin < 6
        Qu = Inf(1,n);  % 1/Inf in MATLAB returns 0 (what we want later)
    elseif numel(Qu) == 1
        Qu = repmat(Qu,1,n);
    elseif numel(Qu) ~= n
        error('protoSParams: The length of "Qu" must be 1 or match "n"');
    end
    
    switch type % check filter type 
        case 'BUTT'
            if nargin == 7
                warning('protoSParams: Butterworth does not have a ripple value. Ignoring.');
            end
            g_coef = getGCoef(n); % get g-coefficients with given order
        case 'C_RL'
            if nargin ~= 7
                error('protoSParams: Chebyshev Return Loss specified is lacking the correct number of inputs');
            end
            g_coef = getGCoef(n,'RL',ripple);
        case 'C_PR'
            if nargin ~= 7
                error('protoSParams: Chebyshev Passband Ripple specified is lacking the correct number of inputs');
            end
            g_coef = getGCoef(n,'PR',ripple);
        otherwise
            error('protoSParams: Unrecognized filter "type"');
    end
    
    % create empty s-parameter data matrix
    sData = complex(zeros(2,2,length(fSweep)),zeros(2,2,length(fSweep)));
    
    R = zeros(n+2,n+2);
    SU = zeros(n+2,n+2);
    M = zeros(n+2,n+2);
    A_inv = zeros(n+2,n+2);
    
    R(1,1) = 1;
    R(n+2,n+2) = 1;

    % Find S across frequency
    if(f0 ~= 0)
        normFreqs = 1/FBW * (fSweep/f0 - f0./fSweep);
    else
        normFreqs = 1/FBW * fSweep;
    end
    S = 1i*normFreqs;

    % adjustment for finite Qu (d = 1/(FBW*Qu))
    d = 1./(FBW*Qu); 

    % Find M assuming no self coupling and only mainline coupling
    M(sub2ind(size(M),2:n+2,1:n+1)) = ...
        1i./sqrt(g_coef(1:end-1).*g_coef(2:end));
    M = M + M.';

    % Find A matrix
    for i=1:length(fSweep)
        SU(sub2ind(size(SU),2:n+1,2:n+1)) = S(i) + d;

        A_inv = inv(R + SU + M);
        
        % H's lecture slide equation
        sData(1,1,i) = 1-2*A_inv(1,1);
        sData(1,2,i) = 2*A_inv(1,n+2);
        sData(2,1,i) = 2*A_inv(n+2,1);
        sData(2,2,i) = 1-2*A_inv(n+2,n+2);
    end    

    s_params = sparameters(sData,fSweep);
end
