function [means, variances] = sliding_window_stats(img, window_size)
    % SLIDING_WINDOW_STATS - Compute local mean and variance for each channel
    %
    % Inputs:
    %   img - Raw Bayer pattern image
    %   window_size - Size of the sliding window (e.g., 15)
    %
    % Outputs:
    %   means - Cell array {R, G1, G2, B} of mean values at each window position
    %   variances - Cell array {R, G1, G2, B} of variance values at each window position
    
    % Separate channels
    [R, G1, G2, B] = separate_channels(img);
    
    % Initialize output cell arrays
    means = cell(1, 4);
    variances = cell(1, 4);
    
    % Process each channel
    channels = {R, G1, G2, B};
    channel_names = {'R', 'G1', 'G2', 'B'};
    
    for c = 1:4
        channel = channels{c};
        [h, w] = size(channel);
        
        % Initialize arrays to store statistics
        local_means = [];
        local_vars = [];
        
        % Slide window across the channel
        half_win = floor(window_size / 2);
        
        for i = half_win+1 : h-half_win
            for j = half_win+1 : w-half_win
                % Extract window
                window = channel(i-half_win:i+half_win, j-half_win:j+half_win);
                
                % Compute statistics
                local_means(end+1) = mean(window(:));
                local_vars(end+1) = var(window(:));
            end
        end
        
        % Store results
        means{c} = local_means;
        variances{c} = local_vars;
    end
end
