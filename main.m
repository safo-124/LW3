function main()
    % MAIN - Execute all tasks for Lab 3: Digital Image Formation and Processing
    % This function runs through all the required tasks without requiring input parameters
    
    fprintf('=== Lab 3: Digital Image Formation and Processing ===\n\n');
    
    %% Task 1: Load images and convert to double
    fprintf('Task 1: Loading images...\n');
    img_natural = im2double(imread('natural.tiff'));
    img_outoffocus = im2double(imread('outoffocus.tiff'));
    fprintf('  Images loaded successfully.\n\n');
    
    %% Task 2: Visualize Bayer pattern
    fprintf('Task 2: Visualizing Bayer mosaic arrays...\n');
    visualize_bayer(img_natural, img_outoffocus);
    fprintf('  Bayer patterns displayed.\n\n');
    
    %% Task 3: Separate into RGGB channels
    fprintf('Task 3: Separating channels (RGGB pattern)...\n');
    [R_nat, G1_nat, G2_nat, B_nat] = separate_channels(img_natural);
    [R_oof, G1_oof, G2_oof, B_oof] = separate_channels(img_outoffocus);
    visualize_channels(R_nat, G1_nat, G2_nat, B_nat, 'Natural Image');
    visualize_channels(R_oof, G1_oof, G2_oof, B_oof, 'Out-of-Focus Image');
    fprintf('  Channels separated and visualized.\n\n');
    
    %% Task 4: Analyze noise with sliding window
    fprintf('Task 4: Computing sliding window statistics...\n');
    window_size = 15;
    [means_oof, vars_oof] = sliding_window_stats(img_outoffocus, window_size);
    fprintf('  Statistics computed for out-of-focus image.\n\n');
    
    %% Task 5: Fit noise model
    fprintf('Task 5: Fitting noise model (variance = a*mean + b)...\n');
    [a_params, b_params] = fit_noise_model(means_oof, vars_oof);
    fprintf('  Noise parameters estimated:\n');
    fprintf('    R:  a = %.6f, b = %.6f\n', a_params(1), b_params(1));
    fprintf('    G1: a = %.6f, b = %.6f\n', a_params(2), b_params(2));
    fprintf('    G2: a = %.6f, b = %.6f\n', a_params(3), b_params(3));
    fprintf('    B:  a = %.6f, b = %.6f\n', a_params(4), b_params(4));
    fprintf('\n');
    
    %% Task 6: Apply forward variance stabilization transform
    fprintf('Task 6: Applying variance stabilization transform...\n');
    img_nat_transformed = apply_forward_transform(img_natural, a_params, b_params);
    img_oof_transformed = apply_forward_transform(img_outoffocus, a_params, b_params);
    fprintf('  Transform applied to both images.\n\n');
    
    %% Task 7: Verify transformation effectiveness
    fprintf('Task 7: Verifying variance stabilization...\n');
    [means_oof_trans, vars_oof_trans] = sliding_window_stats(img_oof_transformed, window_size);
    compare_mean_variance_plots(means_oof, vars_oof, means_oof_trans, vars_oof_trans, a_params, b_params);
    fprintf('  Verification complete. Check plots for flat variance.\n\n');
    
    %% Task 8: DCT denoising
    fprintf('Task 8: Applying DCT denoising filter...\n');
    lambda = 3.0;  % Threshold parameter - tune for best results
    img_nat_denoised = dct_denoise(img_nat_transformed, lambda);
    fprintf('  Denoising applied with threshold lambda = %.1f\n\n', lambda);
    
    %% Task 9: Apply inverse transform
    fprintf('Task 9: Applying inverse variance stabilization...\n');
    img_nat_filtered = apply_inverse_transform(img_nat_denoised, a_params, b_params);
    img_nat_original = apply_inverse_transform(img_nat_transformed, a_params, b_params);
    fprintf('  Inverse transform applied.\n\n');
    
    %% Task 10: Compare filtered results
    fprintf('Task 10: Comparing filtered and original images...\n');
    figure('Name', 'Task 10: Filtered vs Original (Natural Image)', 'NumberTitle', 'off');
    subplot(1,2,1); imshow(img_nat_original, []); title('Natural (no filtering)');
    subplot(1,2,2); imshow(img_nat_filtered, []); title('Natural (DCT filtered)');
    fprintf('  Comparison displayed.\n\n');
    
    %% Task 11: Demosaicing
    fprintf('Task 11: Performing demosaicing...\n');
    img_rgb = demosaic_simple(img_nat_filtered);
    figure('Name', 'Task 11: Demosaiced Image', 'NumberTitle', 'off');
    imshow(img_rgb, []);
    title('Demosaiced RGB Image (before white balance)');
    fprintf('  Demosaicing complete.\n\n');
    
    %% Task 12: White balancing
    fprintf('Task 12: Applying white balance...\n');
    img_wb = white_balance(img_rgb);
    figure('Name', 'Task 12: White Balanced Image', 'NumberTitle', 'off');
    imshow(img_wb);
    title('White Balanced Image');
    fprintf('  White balance applied.\n\n');
    
    %% Task 13: Contrast and saturation enhancement
    fprintf('Task 13: Enhancing contrast and saturation...\n');
    img_final = enhance_contrast(img_wb);
    figure('Name', 'Task 13: Final Enhanced Image', 'NumberTitle', 'off');
    imshow(img_final);
    title('Final Enhanced Image');
    fprintf('  Enhancement complete.\n\n');
    
    %% Display final comparison
    figure('Name', 'Final Comparison', 'NumberTitle', 'off');
    subplot(1,3,1); imshow(img_natural, []); title('Original Raw');
    subplot(1,3,2); imshow(img_wb); title('White Balanced');
    subplot(1,3,3); imshow(img_final); title('Final Enhanced');
    
    fprintf('=== All tasks completed successfully! ===\n');
    fprintf('Check the generated figures for results.\n');
end
