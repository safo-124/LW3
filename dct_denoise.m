function img_denoised = dct_denoise(img, lambda)
    % DCT_DENOISE - Sliding window DCT denoising with hard thresholding
    %
    % Inputs:
    %   img - Input image (variance-stabilized)
    %   lambda - Threshold parameter for DCT coefficients
    %
    % Output:
    %   img_denoised - Denoised image
    
    % Parameters
    block_size = 8;
    
    [h, w] = size(img);
    img_denoised = zeros(h, w);
    weight_map = zeros(h, w);  % For averaging overlapping blocks
    
    % Slide window across image
    for i = 1:h-block_size+1
        for j = 1:w-block_size+1
            % Extract block
            block = img(i:i+block_size-1, j:j+block_size-1);
            
            % Apply DCT
            dct_block = dct2(block);
            
            % Hard thresholding
            dct_block(abs(dct_block) < lambda) = 0;
            
            % Inverse DCT
            filtered_block = idct2(dct_block);
            
            % Accumulate result
            img_denoised(i:i+block_size-1, j:j+block_size-1) = ...
                img_denoised(i:i+block_size-1, j:j+block_size-1) + filtered_block;
            weight_map(i:i+block_size-1, j:j+block_size-1) = ...
                weight_map(i:i+block_size-1, j:j+block_size-1) + 1;
        end
    end
    
    % Average overlapping blocks
    img_denoised = img_denoised ./ max(weight_map, 1);
end
