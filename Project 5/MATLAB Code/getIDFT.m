% Returns complex, windowed IDFT of S-parameters
% Inputs:
%   f0:         center frequency of filter (Hertz)
%   fSweep:     vector of frequency points to sweep over (Hertz)
%   S11:        complex vector of linear S11 frequency response
%   oversample: multiplier on sampling rate to interpolate between points
% Optional Inputs:
%   timebounds: array of bounds on time domain sweep (seconds). Defaults to
%               assuming time starts at zero and max time is calculated
%   window:     window array to be used to reduce lobes in the system.
%               Defaults to Nuttall-defined Blackman-Harris window
% Outputs:
%   t:  time vector of points generated (seconds)
%   g:  IDFT vector of S11
%   ts: time vector of slope points generated (seconds)
%   s:  slope of phase response of time domain of S11
function [t,g,ts,s] = getIDFT(f0,fSweep,S11,oversample,timebounds,window)
    if (length(fSweep) == length(S11))
        N = length(fSweep);
    else
        error('getIDFT: frequency and S11 vector must be the same length');
    end
    
    if(size(fSweep,1) == 1) % transpose fSweep if it's a row vector
        fSweep = fSweep.';
    end
    
    if(size(S11,1) == 1) % transpose fSweep if it's a row vector
        S11 = S11.';
    end
    
    % Check to see if center frequency is at center of frequency band
    if(mod(N,2)) % frequency vector has an odd number of components
        if(fSweep((N+1)/2) == f0)
            disp(['Center of frequency vector for AWR aligned appropriately at '...
                num2str(f0,'%.4e') ' Hz']);
        elseif(f0 > fSweep(1) && f0 < fSweep(end))
            error(['getIDFT: Center of frequency vector for AWR NOT aligned. '...
                'Center of vector is ' num2str(fSweep((N+1)/2),'%.4e') ...
                ' Hz when it should be at ' num2str(f0,'%.4e') ' Hz']);
        end
    else % frequency vector has an even number of components
        if(mean(fSweep(N/2 + [0 1])) == f0)
            disp(['Center of frequency vector for AWR aligned appropriately at '...
                num2str(f0,'%.4e') ' Hz']);
        else
            error(['getIDFT: Center of frequency vector for AWR NOT aligned. Center of '...
                'vector is ' num2str(mean(fSweep(N/2 + [0 1])),'%.4e') ' Hz '...
                'when it should be at ' num2str(f0,'%.4e') ' Hz']);
        end
    end

% Create Window (defaults to Nuttall-defined Blackman-Harris window)
    if(nargin == 6)
        if(length(window) == N)
            W = window;
        else
            error('getIDFT: frequency and window vector must be the same length');
        end
    else
        W = nuttallwin(N); % default 
    end
    % Multiply S11 with the Hamming Window
    G = S11.*W;

    % Create an appropriate Time Vector
    BW = fSweep(end) - fSweep(1);
    if(nargin == 4)
        maxTime = (N-1)/BW;
        t = 0:1/(BW*oversample):maxTime;
    elseif(or(nargin == 5,nargin == 6))
        t = timebounds(1):1/(BW*oversample):timebounds(end);
    else
        error('getIDFT: Incorrect number of inputs');
    end

    % Assuming frequency is a column vector and time is a row vector
    % (freq .* t) will return a Nf by Nt sized matrix
    % W will end up being your IDFT matrix
    % Subtract f0 to bring the signal down to baseband
%     W = exp(1i*2*pi*(fSweep - f0).*t);
    
%     W = exp(1i*2*pi*(fSweep - f0).*(t - -0.20e-9));
    
    W = exp(1i*2*pi*(fSweep - f0).*t) .* exp(1i*2*pi*fSweep*0.20e-9 .* ones(1,length(t)));

    % Multiply your signal with the IDFT matrix
    % Then sum along Dimension 1 to sum up along the frequency dimension
    % (done in matrix multiplication)
    % Lastly, divide by the number of frequency points
    g = (G.' * W) / N;
    % g = sum(G .* W , 1) / N;
    
    % Find slope of time domain
    phase = unwrap(angle(g.'));
%     ts = (t(1:end-1)+t(2:end))/2;
    ts = t(1:end-1);
    s = -diff(phase)./diff(t).';
%     plot(t*1e9,20*log10(g))
%     xlim([0 25])
    
end