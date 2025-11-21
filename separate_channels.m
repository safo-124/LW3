function [R, G1, G2, B] = separate_channels(img)
    % SEPARATE_CHANNELS - Extract RGGB subchannels from raw Bayer pattern image
    %
    % Input:
    %   img - Raw image with Bayer pattern
    %
    % Outputs:
    %   R  - Red channel (odd rows, odd cols)
    %   G1 - Green channel 1 (odd rows, even cols)
    %   G2 - Green channel 2 (even rows, odd cols)
    %   B  - Blue channel (even rows, even cols)
    
    % Extract subchannels according to RGGB Bayer pattern
    R = img(1:2:end, 1:2:end);   % Red: odd rows, odd cols
    G1 = img(1:2:end, 2:2:end);  % Green1: odd rows, even cols
    G2 = img(2:2:end, 1:2:end);  % Green2: even rows, odd cols
    B = img(2:2:end, 2:2:end);   % Blue: even rows, even cols
end
