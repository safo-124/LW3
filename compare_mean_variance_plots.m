function compare_mean_variance_plots(means_orig, vars_orig, means_trans, vars_trans, a_params, b_params)
    % COMPARE_MEAN_VARIANCE_PLOTS - Compare mean-variance plots before and after VST
    %
    % Inputs:
    %   means_orig - Original means
    %   vars_orig - Original variances
    %   means_trans - Transformed means
    %   vars_trans - Transformed variances
    %   a_params, b_params - Noise model parameters
    
    channel_names = {'R', 'G1', 'G2', 'B'};
    colors = {'r', 'g', 'g', 'b'};
    
    figure('Name', 'Task 7: Variance Stabilization Verification', 'NumberTitle', 'off');
    
    for c = 1:4
        % Original mean-variance plot
        subplot(4, 2, 2*c-1);
        scatter(means_orig{c}, vars_orig{c}, 1, colors{c}, 'filled', 'MarkerFaceAlpha', 0.3);
        hold on;
        
        % Plot fitted line
        x_fit = linspace(min(means_orig{c}), max(means_orig{c}), 100);
        y_fit = a_params(c) * x_fit + b_params(c);
        plot(x_fit, y_fit, 'k-', 'LineWidth', 2);
        
        xlabel('Local Mean');
        ylabel('Local Variance');
        title(sprintf('%s: Original (Signal-Dependent)', channel_names{c}));
        grid on;
        hold off;
        
        % Transformed mean-variance plot
        subplot(4, 2, 2*c);
        scatter(means_trans{c}, vars_trans{c}, 1, colors{c}, 'filled', 'MarkerFaceAlpha', 0.3);
        hold on;
        
        % Plot horizontal line at variance = 1
        x_range = xlim;
        plot(x_range, [1 1], 'k--', 'LineWidth', 2);
        
        xlabel('Local Mean');
        ylabel('Local Variance');
        title(sprintf('%s: Transformed (Stabilized)', channel_names{c}));
        legend('Data', 'Target (var=1)', 'Location', 'best');
        grid on;
        hold off;
    end
end
