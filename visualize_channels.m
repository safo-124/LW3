function visualize_channels(R, G1, G2, B, img_title)
    % VISUALIZE_CHANNELS - Display the four RGGB subchannels
    %
    % Inputs:
    %   R, G1, G2, B - The four color subchannels
    %   img_title - Title for the figure
    
    figure('Name', ['Task 3: Channel Separation - ' img_title], 'NumberTitle', 'off');
    
    subplot(2,2,1);
    imshow(R, []);
    title('R Channel (odd rows, odd cols)');
    colorbar;
    
    subplot(2,2,2);
    imshow(G1, []);
    title('G1 Channel (odd rows, even cols)');
    colorbar;
    
    subplot(2,2,3);
    imshow(G2, []);
    title('G2 Channel (even rows, odd cols)');
    colorbar;
    
    subplot(2,2,4);
    imshow(B, []);
    title('B Channel (even rows, even cols)');
    colorbar;
end
