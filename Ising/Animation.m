load("DredAnti.mat")

vid = VideoWriter('AniNeg');
vid.FrameRate = 30;
open(vid)

f = figure(1);

for i = 1:size(redC, 3)
    imagesc(redC(:, :, i))
    set(gca,'YTick',[]) % Remove the ticks in the y axis
    set(gca,'Position',[0 0 1 1]) % Make the axes occupy the hole figure
    f.Position = [250 250 500 500]; % Modify figure size
    T(i) = getframe();
    (i/size(redC, 3))*100
end

writeVideo(vid, T)
close(vid)