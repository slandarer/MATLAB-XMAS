function XmasTree2025_3
fig = figure('Units','normalized', 'Position',[.1,.1,.4,.82],...
    'Color',[0,9,33]/255, 'UserData',40 + [60,65,75,72,0,59,64,57,74,0,63,59,57,0,1,6,45,75,61,74,28,57,76,57,1,1]);
axes('Parent',fig, 'Position',[-1/12,-1/3+1/15,1+1/6,1+2/3], 'UserData',97 + [18,11,0,13,3,0,17,4,17],...
      'XLim',[-1.5,1.5], 'YLim',[-1.5,1.5], 'ZLim',[-1.3, 4.2], 'DataAspectRatio', [1,1,1], 'NextPlot','add',...
      'Projection','perspective', 'Color',[0,9,33]/255, 'XColor','none', 'YColor','none', 'ZColor','none')

tt = linspace(0, 2*pi, 11); rr = mod(1:10,2)*.7 + .3;
tt(end) = []; xx = cos(tt).*rr; yy = sin(tt).*rr;
bX = rand([1, 5e3]).*2 - 1; bY = rand([1, 5e3]).*2 - 1;
ind = inpolygon(bX, bY, xx, yy); nn = sum(ind);
bX = bX(ind); bY = bY(ind); bR = sqrt(bX.^2 + bY.^2);
pX = xx(1:2:10); pY = yy(1:2:10); 

N = 15; sX = zeros(N, 5); sY = zeros(N, 5); sZ = zeros(N, 5);
for i = 1:N
    tt = i.*pi./8;
    tXY1 = [cos(tt), - sin(tt); sin(tt), cos(tt)]*[(bX + rand([1, nn]).*.1); (bY + rand([1, nn]).*.1)].*(1 - i/N.*.8);
    tXY2 = [cos(tt), - sin(tt); sin(tt), cos(tt)]*[pX; pY].*(1 - i/N.*.8);
    sX(i,:) = tXY2(1,:); sY(i,:) = tXY2(2,:); sZ(i,:) = i./10 + (i/N);
    tX = tXY1(1,:); tY = tXY1(2,:); tZ = i./10 + bR.*(i/N) + rand([1, nn]).*.1;
    tC1 = repmat([79,148,204]./255, [nn,1]) + rand([nn, 3]).*.4; tC1(tC1 > 1) = 1;
    scatter3(tX, tY, tZ, 21, 'filled','MarkerFaceAlpha',.2,'MarkerEdgeAlpha',.1, 'CData',tC1)
end
scatter3(tX(1:ceil(nn/4)).*.5, tY(1:ceil(nn/4)).*.5, 4.2 - tZ(1:ceil(nn/4)), ...
    21, [79,148,204]./255 , 'filled','MarkerFaceAlpha',.2,'MarkerEdgeAlpha',.1, 'CData',tC1(1:ceil(nn/4),:))
for i = 1:5
    plot3(sX(:,i).*.95, sY(:,i).*.95, sZ(:,i), 'Color',[255,223,153, 100]./255, 'LineWidth',2)
end
scatter3(sX(:).*.95, sY(:), sZ(:), 151, [255,223,153]./255 , 'filled','MarkerFaceAlpha',.3,'MarkerEdgeAlpha',.1)
scatter3(sX(:).*.95, sY(:), sZ(:), 51, [255,223,153]./255 , 'filled','MarkerFaceAlpha',.7,'MarkerEdgeAlpha',.1)
Rx = @(V, theta) V*[1 0 0; 0 cos(theta) sin(theta); 0 -sin(theta) cos(theta)];
w = .3; R = .62; r = .4; T = (1/8:1/8:(2 - 1/8)).'.*pi;
V8 = [ 0, 0, w;  0, 0,-w;
       1, 0, 0;  0, 1, 0; -1, 0, 0;  0,-1,0;
       R, R, 0; -R, R, 0; -R,-R, 0;  R,-R,0;
       cos(T).*r, sin(T).*r, T.*0];
F8 = [1,3,25; 1,3,11; 2,3,25; 2,3,11; 1,7,11; 1,7,13; 2,7,11; 2,7,13;
      1,4,13; 1,4,15; 2,4,13; 2,4,15; 1,8,15; 1,8,17; 2,8,15; 2,8,17;
      1,5,17; 1,5,19; 2,5,17; 2,5,19; 1,9,19; 1,9,21; 2,9,19; 2,9,21;
      1,6,21; 1,6,23; 2,6,21; 2,6,23; 1,10,23; 1,10,25; 2,10,23; 2,10,25];
V8 = Rx(V8.*.25, pi/2) + [0,0,2.8];
patch('Faces',F8, 'Vertices',V8, 'FaceColor',[255,223,153]./255,...
      'EdgeColor',[255,223,153]./255, 'FaceAlpha', .2)

[gX, gY]=meshgrid(linspace(-1.5, 1.5, 50));
gX = gX + rand(50, 50).*.1; gY = gY + rand(50, 50).*.1; 
gZ = cos(sqrt(gX.^2 + gY.^2).*15)./10 + rand(50, 50).*.03;
alp = sqrt(gX.^2 + gY.^2); alp = (1 - alp./max(alp)).*.3;
scatter3([0; gX(:)], [0; gY(:)], [100; gZ(:)], 21,[79,148,204]./255, 'filled', ...
    'MarkerEdgeColor','none','MarkerFaceAlpha','flat', 'AlphaData',[1; alp(:)])

sXYZ1 = rand(200,3).*[4,4,4.4] - [2,2,.9]; sZ1 = (rand([200, 1]).*12).^3 + 2;
sC1 = repmat([79,148,204]./255, [200,1]) + rand([200, 3]); sC1(sC1 > 1) = 1;
sHdl1 = scatter3(sXYZ1(:,1), sXYZ1(:,2), sXYZ1(:,3), 'filled','MarkerFaceAlpha',.04, ...
    'MarkerEdgeAlpha',.1, 'CData',sC1, 'SizeData',sZ1);

sXYZ2 = rand(200,3).*[4,4,4.4] - [2,2,.9];
sHdl2 = plot3(sXYZ2(1:90,1),sXYZ2(1:90,2),sXYZ2(1:90,3), '*', 'Color',[.8,.8,.8]);
sHdl3 = plot3(sXYZ2(91:200,1),sXYZ2(91:200,2),sXYZ2(91:200,3), '.', 'Color',[.6,.6,.6]);

%                                                                        在这改名字 ↓
annotation(fig,'textbox',[0,.05,1,.09], 'Color',[1 1 1], 'String','Merry Christmas XXX',...
    'HorizontalAlignment','center', 'FontWeight','bold', 'FontSize',48,...
    'FontName','华文宋体', 'FontAngle','italic', 'FitBoxToText','off','EdgeColor','none');
for i=1:1e8
    sXYZ1(:,3) = sXYZ1(:,3) - [.01.*ones(100,1); .02.*ones(100,1)];
    sXYZ1(sXYZ1(:,3)<-.9, 3) = sXYZ1(sXYZ1(:,3) < -.9, 3) + 5;
    sXYZ2(:,3) = sXYZ2(:,3) - [.015.*ones(100,1); .028.*ones(100,1)];
    sXYZ2(sXYZ2(:,3)<-.9, 3) = sXYZ2(sXYZ2(:,3) < -.9, 3) + 5;
    sHdl1.ZData = sXYZ1(:,3);
    sHdl2.ZData = sXYZ2(1:90,3);
    sHdl3.ZData = sXYZ2(91:200,3);
    view([i,17]); drawnow; pause(.05)
end
end

