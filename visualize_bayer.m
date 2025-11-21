function visualize_bayer(img_natural, img_outoffocus)
    % VISUALIZE_BAYER - Display images and illustrate Bayer mosaic structure
    %
    % Inputs:
    %   img_natural - Natural raw image
    %   img_outoffocus - Out-of-focus raw image
    
    figure('Name', 'Task 2: Bayer Pattern Visualization', 'NumberTitle', 'off');
    
    % Display full images
    subplot(2,3,1);
    imshow(img_natural, []);
    title('Natural Image (Raw)');
    
    subplot(2,3,4);
    imshow(img_outoffocus, []);
    title('Out-of-Focus Image (Raw)');
    
    % Extract and display small patches showing Bayer pattern
    patch_size = 40;
    patch_nat = img_natural(100:100+patch_size-1, 100:100+patch_size-1);
    patch_oof = img_outoffocus(100:100+patch_size-1, 100:100+patch_size-1);
    
    subplot(2,3,2);
    imshow(patch_nat, []);
    title('Bayer Pattern Detail (Natural)');
    
    subplot(2,3,5);
    imshow(patch_oof, []);
    title('Bayer Pattern Detail (Out-of-Focus)');
    
    % Create illustration of RGGB pattern
    subplot(2,3,[3,6]);
    bayer_pattern = zeros(8, 8, 3);
    % Red pixels (odd rows, odd cols)
    bayer_pattern(1:2:end, 1:2:end, 1) = 1;
    % Green pixels (odd rows, even cols) - G1
    bayer_pattern(1:2:end, 2:2:end, 2) = 1;
    % Green pixels (even rows, odd cols) - G2
    bayer_pattern(2:2:end, 1:2:end, 2) = 1;
    % Blue pixels (even rows, even cols)
    bayer_pattern(2:2:end, 2:2:end, 3) = 1;
    
    imshow(imresize(bayer_pattern, 50, 'nearest'));
    title('RGGB Bayer Pattern');
    text(200, 450, 'R  G1  R  G1', 'Color', 'white', 'FontSize', 12, 'HorizontalAlignment', 'center');
    text(200, 470, 'G2 B  G2 B', 'Color', 'white', 'FontSize', 12, 'HorizontalAlignment', 'center');
end
