function [a_params, b_params] = fit_noise_model(means, variances)
    % FIT_NOISE_MODEL - Fit linear noise model: variance = a * mean + b
    %
    % Inputs:
    %   means - Cell array {R, G1, G2, B} of mean values
    %   variances - Cell array {R, G1, G2, B} of variance values
    %
    % Outputs:
    %   a_params - Array [a_R, a_G1, a_G2, a_B] (slopes)
    %   b_params - Array [b_R, b_G1, b_G2, b_B] (intercepts)
    
    a_params = zeros(1, 4);
    b_params = zeros(1, 4);
    channel_names = {'R', 'G1', 'G2', 'B'};
    colors = {'r', 'g', 'g', 'b'};
    
    figure('Name', 'Task 5: Mean-Variance Scatter Plots and Fitted Lines', 'NumberTitle', 'off');
    
    for c = 1:4
        % Get data for this channel
        x = means{c};
        y = variances{c};
        
        % Fit linear model: y = a*x + b
        p = polyfit(x, y, 1);
        a_params(c) = p(1);
        b_params(c) = p(2);
        
        % Plot scatter and fitted line
        subplot(2, 2, c);
        scatter(x, y, 1, colors{c}, 'filled', 'MarkerFaceAlpha', 0.3);
        hold on;
        
        % Generate fitted line
        x_fit = linspace(min(x), max(x), 100);
        y_fit = a_params(c) * x_fit + b_params(c);
        plot(x_fit, y_fit, 'k-', 'LineWidth', 2);
        
        xlabel('Local Mean');
        ylabel('Local Variance');
        title(sprintf('%s: var = %.4f * mean + %.6f', channel_names{c}, a_params(c), b_params(c)));
        legend('Data', 'Fitted Line', 'Location', 'northwest');
        grid on;
        hold off;
    end
end
