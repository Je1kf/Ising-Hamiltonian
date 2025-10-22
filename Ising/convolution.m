load("Dred.mat")


w = [0.05, 0.1, 0.05; 0.1, 0.5, 0.1; 0.05, 0.1, 0.05];



vid = VideoWriter('AniConvNeg');
vid.FrameRate = 30;
open(vid)

f = figure(1);

for i = 1:size(redC, 3)
    X = redC(:, :, i);
    Y = conv2(X, w);
    imagesc(Y)
    set(gca,'YTick',[]) % Remove the ticks in the y axis
    set(gca,'Position',[0 0 1 1]) % Make the axes occupy the hole figure
    f.Position = [250 250 500 500]; % Modify figure size
    T(i) = getframe();
end

writeVideo(vid, T)
close(vid)