function img_recovered = apply_inverse_transform(img_transformed, a_params, b_params)
    % APPLY_INVERSE_TRANSFORM - Apply inverse variance stabilization
    %
    % Formula: a_c * (1/4 * D^2 + 1/4 * sqrt(3/2) * D^-1 - 11/8 * D^-2 
    %               + 5/8 * sqrt(3/2) * D^-3 - 1/8 - b_c / a_c^2)
    %
    % Inputs:
    %   img_transformed - Transformed/filtered image
    %   a_params - Array [a_R, a_G1, a_G2, a_B]
    %   b_params - Array [b_R, b_G1, b_G2, b_B]
    %
    % Output:
    %   img_recovered - Recovered image in original intensity scale
    
    img_recovered = zeros(size(img_transformed));
    [h, w] = size(img_transformed);
    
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
            
            % Get parameters
            a_c = a_params(c);
            b_c = b_params(c);
            D = img_transformed(i, j);
            
            % Avoid division by zero
            if abs(D) < 1e-6
                D = 1e-6;
            end
            
            % Apply inverse transformation
            % T^-1(D) = a_c * (1/4*D^2 + 1/4*sqrt(3/2)*D^-1 - 11/8*D^-2 
            %                  + 5/8*sqrt(3/2)*D^-3 - 1/8 - b_c/a_c^2)
            sqrt_3_2 = sqrt(3/2);
            
            result = a_c * (1/4 * D^2 + ...
                           1/4 * sqrt_3_2 * D^(-1) - ...
                           11/8 * D^(-2) + ...
                           5/8 * sqrt_3_2 * D^(-3) - ...
                           1/8 - ...
                           b_c / (a_c^2));
            
            % Clip to valid range
            img_recovered(i, j) = max(0, result);
        end
    end
end
