function img_wb = white_balance(img_rgb)
    % WHITE_BALANCE - Apply white balancing to RGB image
    %
    % Method: Normalize each channel by its maximum value
    % This makes the brightest pixel in the image appear as white (1,1,1)
    %
    % Input:
    %   img_rgb - RGB image [H x W x 3]
    %
    % Output:
    %   img_wb - White balanced RGB image
    
    % Extract RGB channels
    R = img_rgb(:,:,1);
    G = img_rgb(:,:,2);
    B = img_rgb(:,:,3);
    
    % Find maximum value in each channel
    max_R = max(R(:));
    max_G = max(G(:));
    max_B = max(B(:));
    
    % Avoid division by zero
    if max_R == 0, max_R = 1; end
    if max_G == 0, max_G = 1; end
    if max_B == 0, max_B = 1; end
    
    % Normalize each channel
    R_wb = R / max_R;
    G_wb = G / max_G;
    B_wb = B / max_B;
    
    % Combine channels
    img_wb = cat(3, R_wb, G_wb, B_wb);
    
    % Clip to [0, 1] range
    img_wb = max(0, min(1, img_wb));
end
