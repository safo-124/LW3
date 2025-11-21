function img_rgb = demosaic_simple(img)
    % DEMOSAIC_SIMPLE - Simple bilinear interpolation demosaicing for RGGB Bayer pattern
    %
    % Input:
    %   img - Raw Bayer pattern image
    %
    % Output:
    %   img_rgb - Demosaiced RGB image [H x W x 3]
    
    [h, w] = size(img);
    
    % Separate channels
    [R, G1, G2, B] = separate_channels(img);
    
    % Get dimensions of subchannels
    [h_sub, w_sub] = size(R);
    
    % Create coordinate grids for interpolation
    % Original positions in the full image
    % R is at odd rows, odd cols -> (1, 1), (1, 3), (3, 1), (3, 3),...
    % G1 is at odd rows, even cols -> (1, 2), (1, 4), (3, 2), (3, 4),...
    % G2 is at even rows, odd cols -> (2, 1), (2, 3), (4, 1), (4, 3),...
    % B is at even rows, even cols -> (2, 2), (2, 4), (4, 2), (4, 4),...
    
    % Original grids (in full image coordinates)
    [X_full, Y_full] = meshgrid(1:w, 1:h);
    
    % Grids for each subchannel (in subchannel coordinates)
    [X_sub, Y_sub] = meshgrid(1:w_sub, 1:h_sub);
    
    % Grids for original positions in full image
    X_R = 2*X_sub - 1;   % Odd columns
    Y_R = 2*Y_sub - 1;   % Odd rows
    
    X_G1 = 2*X_sub;      % Even columns
    Y_G1 = 2*Y_sub - 1;  % Odd rows
    
    X_G2 = 2*X_sub - 1;  % Odd columns
    Y_G2 = 2*Y_sub;      % Even rows
    
    X_B = 2*X_sub;       % Even columns
    Y_B = 2*Y_sub;       % Even rows
    
    % Interpolate each channel to full resolution
    R_full = interp2(X_R, Y_R, R, X_full, Y_full, 'linear', 0);
    G1_full = interp2(X_G1, Y_G1, G1, X_full, Y_full, 'linear', 0);
    G2_full = interp2(X_G2, Y_G2, G2, X_full, Y_full, 'linear', 0);
    B_full = interp2(X_B, Y_B, B, X_full, Y_full, 'linear', 0);
    
    % Combine green channels (average G1 and G2)
    G_full = (G1_full + G2_full) / 2;
    
    % Stack into RGB image
    img_rgb = cat(3, R_full, G_full, B_full);
    
    % Clip values to valid range
    img_rgb = max(0, min(1, img_rgb));
end
