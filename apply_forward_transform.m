function img_transformed = apply_forward_transform(img, a_params, b_params)
    % APPLY_FORWARD_TRANSFORM - Apply Anscombe-like variance stabilization
    %
    % Formula: T(I_c) = 2 * sqrt(I_c / a_c + 3/8 + b_c / a_c^2)
    %
    % Inputs:
    %   img - Raw Bayer pattern image
    %   a_params - Array [a_R, a_G1, a_G2, a_B]
    %   b_params - Array [b_R, b_G1, b_G2, b_B]
    %
    % Output:
    %   img_transformed - Variance-stabilized image
    
    img_transformed = zeros(size(img));
    
    % Apply transformation to each pixel based on its Bayer position
    [h, w] = size(img);
    
    for i = 1:h
        for j = 1:w
            % Determine which channel this pixel belongs to
            if mod(i, 2) == 1 && mod(j, 2) == 1
                % Red channel (odd row, odd col)
                c = 1;
            elseif mod(i, 2) == 1 && mod(j, 2) == 0
                % G1 channel (odd row, even col)
                c = 2;
            elseif mod(i, 2) == 0 && mod(j, 2) == 1
                % G2 channel (even row, odd col)
                c = 3;
            else
                % Blue channel (even row, even col)
                c = 4;
            end
            
            % Apply transformation
            a_c = a_params(c);
            b_c = b_params(c);
            I_c = img(i, j);
            
            % Transform: 2 * sqrt(I_c / a_c + 3/8 + b_c / a_c^2)
            img_transformed(i, j) = 2 * sqrt(max(0, I_c / a_c + 3/8 + b_c / (a_c^2)));
        end
    end
end
