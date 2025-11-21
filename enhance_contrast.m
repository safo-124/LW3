function img_enhanced = enhance_contrast(img_rgb)
    % ENHANCE_CONTRAST - Apply contrast and saturation enhancement
    %
    % Method: Convert to HSV, apply histogram equalization to V channel,
    %         boost saturation, then convert back to RGB
    %
    % Input:
    %   img_rgb - RGB image [H x W x 3]
    %
    % Output:
    %   img_enhanced - Enhanced RGB image
    
    % Convert to HSV color space
    img_hsv = rgb2hsv(img_rgb);
    
    % Extract channels
    H = img_hsv(:,:,1);
    S = img_hsv(:,:,2);
    V = img_hsv(:,:,3);
    
    % Apply histogram equalization to Value channel
    V_eq = histeq(V);
    
    % Boost saturation (increase by 20%)
    S_boosted = min(1, S * 1.2);
    
    % Combine enhanced channels
    img_hsv_enhanced = cat(3, H, S_boosted, V_eq);
    
    % Convert back to RGB
    img_enhanced = hsv2rgb(img_hsv_enhanced);
    
    % Clip to [0, 1] range
    img_enhanced = max(0, min(1, img_enhanced));
end
