function XmasTree2025_4
% 在这里编写祝福
wishes = {'Merry XMAS', 'Merry Chirstmas', 'Happy Holidays!', 'Joy & Peace', 'niubility',...
          'Merry & Bright', 'All The Best This Season', 'Peace And Love To You'};
bless = 'Merry Christmas XXX';


tFig = figure('Units','normalized', 'Position',[.01,.5, .96, .2]);
tAx = axes('Parent',tFig, 'Position',[0,0,1,1], 'NextPlot','add', ...
    'XColor','none', 'YColor','none', 'XLim',[-1,1], 'YLim',[0,1], ...
    'UserData',97 + [18,11,0,13,3,0,17,4,17]);
tTxt = text(tAx, 0, .5, 'slandarer', 'FontSize',100, 'FontWeight','bold', ...
    'FontName','Times new roman', 'HorizontalAlignment','center' );
if ~exist('temp_txt', 'dir'), mkdir('temp_txt'); end
for i = 1:length(wishes)
    if ~exist(['.\temp_txt\',wishes{i},'.png'], 'file')
        tTxt.String = wishes{i};
        saveas(tFig, ['.\temp_txt\',wishes{i},'.png']);
    end
end
close(tFig)
STR{length(wishes)} = []; LS = zeros(1, length(wishes));

for i = 1:length(wishes)
    tPic = imread(['.\temp_txt\',wishes{i},'.png']);
    tPic = imresize(tPic(:,:,1), [50, 400]);
    tPic = tPic(:, sum(tPic < 255, 1) > 0);
    LS(i) = size(tPic, 2);
    STR{i} = double(tPic(end:-1:1,:))./255;
end

CList = [23,45,24; 27,50,30; 41,82,42; 49,93,40; 81,141,51;
    108,166,63; 148,205,108]./255;
mainFig = figure('Units','normalized', 'Position',[.1,.1,.5,.8], 'Color',[0,9,33]/255);
mainAx = axes('Parent',mainFig, 'NextPlot','add', 'DataAspectRatio',[1,1,1], ...
    'Projection','perspective', 'Color',[0,9,33]/255, 'XColor','none', ...
    'YColor','none', 'ZColor','none', 'XLim',[-10,10], 'YLim',[-10,10], ...
    'ZLim', [-3,25], 'Position', [-1/12,-1/6+1/8,1+1/6,1+1/3]);

for i = 1:17
Len = 400 - (i-1)*20;
[RMesh, ZMesh] = meshgrid(linspace(0,1,Len)./60.*Len, linspace(0,1,60));
tCMesh = ones(60, Len, 3);
tTheta = linspace(0, 2*pi, 9) + rand(1,1)*2*pi;
tLS = find(LS<Len);
for j = 1:9
    tCind = randi([1, size(CList,1)], [1,1]);
    CMesh = tCMesh; 
    CMesh(:,:,1) = CList(tCind,1);
    CMesh(:,:,2) = CList(tCind,2);
    CMesh(:,:,3) = CList(tCind,3);
    if ~isempty(tLS) && i < 12
        tTind = randi([1, length(tLS)], [1,1]);
        tR = (1 - STR{tLS(tTind)}) + STR{tLS(tTind)}.*CList(tCind,1);
        tG = (1 - STR{tLS(tTind)}) + STR{tLS(tTind)}.*CList(tCind,2);
        tB = (1 - STR{tLS(tTind)}) + STR{tLS(tTind)}.*CList(tCind,3);
        CMesh(6:55,(1:LS(tLS(tTind))) + floor((Len - LS(tLS(tTind)))/2),1) = tR;
        CMesh(6:55,(1:LS(tLS(tTind))) + floor((Len - LS(tLS(tTind)))/2),2) = tG;
        CMesh(6:55,(1:LS(tLS(tTind))) + floor((Len - LS(tLS(tTind)))/2),3) = tB;
    end
    tt = tTheta(j) + (rand(1,1) - .5).*(pi/15);
    surf(mainAx, cos(tt).*RMesh, sin(tt).*RMesh, ZMesh + i - 1, 'EdgeColor','none', 'CData',CMesh)
end
end
plot3(mainAx, 0,0,18.2,'p', 'MarkerSize',42,'MarkerFaceColor',[255,223,153]/255,'MarkerEdgeColor','none','LineWidth', 1);
plot3(mainAx, 0,0,18.2,'p', 'MarkerSize',25,'MarkerFaceColor',[254,238,144]/255,'MarkerEdgeColor','none','LineWidth', 1);
starLightHdl = scatter3(mainAx, 0,0,18.2,8000,'o','MarkerFaceColor','w','MarkerEdgeColor','w','MarkerEdgeAlpha',0,'MarkerFaceAlpha', 0.1);
annotation(mainFig,'textbox',[0,.05,1,.09], 'Color',[1 1 1], 'String',bless,...
    'HorizontalAlignment','center', 'FontWeight','bold', 'FontSize',48,...
    'FontName','Monotype Corsiva', 'FontAngle','italic', 'FitBoxToText','off','EdgeColor','none');

sXYZ = rand(200,3).*[20,20,28] - [10,10,3];
sHdl1 = plot3(mainAx, sXYZ(1:90,1),sXYZ(1:90,2),sXYZ(1:90,3), '*', 'Color',[.8,.8,.8]);
sHdl2 = plot3(mainAx, sXYZ(91:200,1),sXYZ(91:200,2),sXYZ(91:200,3), '.', 'Color',[.6,.6,.6]);
for i=1:1e8
    sXYZ(:,3) = sXYZ(:,3) - [.1.*ones(90,1); .2.*ones(110,1)];
    sXYZ(sXYZ(:,3) < -3, 3) = sXYZ(sXYZ(:,3) < -3, 3) + 28.5;
    sHdl1.ZData = sXYZ(1:90,3); sHdl2.ZData = sXYZ(91:200,3);
    starLightHdl.SizeData=8000+sin(i/5).*1600;
    view([i,14]);
    drawnow;pause(.05)
end
end