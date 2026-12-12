function XmasTree2026_1
% By slandarer
fig = figure('Units','normalized', 'Position',[.1,.1,.4,.82], 'Color',[0,9,33]/255, ...
    'UserData',40 + [60,65,75,72,0,59,64,57,74,0,63,59,57,0,1,6,45,75,61,74,28,57,76,57,1,1]);
ax = axes('Parent',fig, 'Position',[-1/12, -3/15, 7/6, 5/3], ...
    'UserData',97 + [18,11,0,13,3,0,17,4,17], 'NextPlot','add', ...
    'DataAspectRatio',[1,1,1], 'Projection','perspective', 'Color',[0,9,33]/255, ...
    'XLim',[-1.8,1.8], 'YLim',[-1.8,1.8], 'ZLim',[-.4, 3], ...
    'XColor','none', 'YColor','none', 'ZColor','none');

%% Greeting text (祝福文字)
annotation(fig,'textbox',[0,.08,1,.09], 'Color',[1,1,1], 'String','Merry Christmas xxx',...
    'HorizontalAlignment','center', 'FontWeight','bold', 'FontSize',48,...
    'FontName','华文宋体', 'FontAngle','italic', 'FitBoxToText','off','EdgeColor','none');
annotation(fig,'textbox',[0,.05,1,.04], 'Color',[1 1 1].*.7, 'String','MAY ALL YOUR WISHES COME TRUE',...
    'HorizontalAlignment','center', 'FontSize',16,...
    'FontName','Times New Roman', 'FitBoxToText','off','EdgeColor','none');

%% Draw the main Christmas tree body (绘制圣诞树主体)
N = 4;  
t = linspace(0, 2*pi, 9);
zl = repelem(linspace(0, 2, N + 1), 2);
m = mod(0:(2*N + 1), 2);
rl = max((2 - zl).*m*.55, .1);   
rl([1 end end-1]) = 0;
zl = zl + ~m*.1;
zw = [.09, .09, -.4, -.4];
rw = [0, .1, .2, 0];

pl = {zl, [148,205,108]./255, 'EdgeColor',[49,93,40]./255, 'LineWidth',1};
% pl = {zl, [64,135,84]./255, 'EdgeColor',[49,93,40]./255, 'LineWidth',1};
pw = {zw, [141,70,54]./255, 'EdgeColor',[56,21,14]./255, 'LineWidth',1};
for k = 2:length(t)
    % Draw leaves (绘制树叶)
    fill3(ax, cos(t(k)).*rl, sin(t(k)).*rl, pl{:})
    fill3(ax, cos(t(k) + pi/12).*rl.*.9, sin(t(k) + pi/12).*rl.*.9, pl{:})
    fill3(ax, cos(t(k) + pi/6 ).*rl.*.9, sin(t(k) + pi/6 ).*rl.*.9, pl{:})
    % Draw trunk (绘制树干)
    fill3(ax, cos(t(k)).*rw, sin(t(k)).*rw, pw{:})
    fill3(ax, cos(t(k) + pi/12).*rw.*.6, sin(t(k) + pi/12).*rw.*.6, pw{:})
    fill3(ax, cos(t(k) + pi/6 ).*rw.*.6, sin(t(k) + pi/6 ).*rw.*.6, pw{:})
end

%% Draw the 3D five-pointed star (绘制立体五角星)
w = .07; r = .2; t = linspace(pi/2, pi/2 + 2*pi, 11);
r = r.*(1 - mod(0:10, 2).*(1 - .5));
V5 = [[t.*0; cos(t).*r; sin(t).*r].'; w, 0, 0; - w, 0, 0];
F5 = [1:10; 2:11].'; o = ones(10, 1);
F5 = [12.*o, F5; 13.*o, F5];
V5 = V5 + repmat([0,0,2.21], [13, 1]);
patch(ax, 'Faces',F5, 'Vertices',V5, 'FaceColor',[255,223,153]./255,...
          'EdgeColor',[255,202,58]./255, 'LineWidth',1)

%% Draw gift boxes (绘制礼物盒子)
set(xmasGift3D(ax, [213,72,69]./255), 'Matrix', ...
    makehgtform('translate',[.7,0,-.25])*makehgtform('scale', .15));
set(xmasGift3D(ax, [76,103,86]./255), 'Matrix', ...
    makehgtform('zrotate', pi)*makehgtform('translate',[.7,0,-.25])*makehgtform('scale', [.1, .2, .15]));
set(xmasGift3D(ax, [75,115,191]./255), 'Matrix', ...
    makehgtform('zrotate', pi/4)*makehgtform('translate',[.5,0,-.25])*makehgtform('scale', [.1, .2, .15]));
set(xmasGift3D(ax, [87,124,156]./255), 'Matrix', ...
    makehgtform('zrotate', -pi/3)*makehgtform('translate',[.8,0,-.25])*makehgtform('scale', [.16, .1, .1]));
set(xmasGift3D(ax, [213,72,69]./255), 'Matrix', ...
    makehgtform('zrotate', pi+pi/4)*makehgtform('translate',[.7,0,-.25])*makehgtform('scale', .15));
set(xmasGift3D(ax, [76,103,86]./255), 'Matrix', ...
    makehgtform('zrotate', -pi/2)*makehgtform('translate',[.5,0,-.25])*makehgtform('scale', [.15, .15, .12]));

%% Draw the string lights (绘制彩灯)
X = cos(t.').*rl(2:2:(end - 1)); X = X(:);
Y = sin(t.').*rl(2:2:(end - 1)); Y = Y(:);
Z = ones(size(t.')).*zl(2:2:(end - 1)); Z = Z(:);
CL = [213,72,69; 75,115,191; 255,204,51]./255;
CL = CL(randi(size(CL, 1), size(Z)), :);
scatter3(ax, X, Y, Z, 150, 'filled', 'o', 'CData',CL, 'MarkerEdgeColor','none', 'MarkerFaceAlpha',.5)
scatter3(ax, X, Y, Z, 15, 'filled', 'o', 'CData',CL, 'MarkerEdgeColor','none', 'MarkerFaceAlpha',.9)
xf = @(R, T) cos(T).*(R + .03);
yf = @(R, T) sin(T).*(R + .03);
zf = @(R) 2.*(1 - R./1.1);
T1 = linspace(0, 1.5*2*pi, 120);
R1 = 1.1.*sqrt(linspace(.01, 1, 120));
plot3(ax, xf(R1, T1), yf(R1, T1), zf(R1), '.', 'LineWidth',2, 'Color',[253,249,220]/255, 'MarkerSize',5)
plot3(ax, xf(R1, T1 + pi), yf(R1, T1 + pi), zf(R1), '.', 'LineWidth',2, 'Color',[253,249,220]/255, 'MarkerSize',5)
T2 = linspace(0, 1.5*2*pi, 20);
R2 = 1.1.*sqrt(linspace(.01, 1, 20));
scatter3(ax, xf(R2, T2), yf(R2, T2), zf(R2), 300, 'Marker','o', 'MarkerEdgeColor','none',...
    'MarkerFaceColor',[253,249,220]/255, 'MarkerFaceAlpha',.3)
scatter3(ax, xf(R2, T2), yf(R2, T2), zf(R2), 50,'Marker','o','MarkerEdgeColor','none',...
    'MarkerFaceColor',[231,217,129]./255, 'MarkerFaceAlpha',.95)
scatter3(ax, xf(R2, T2 + pi), yf(R2, T2 + pi), zf(R2), 300, 'Marker','o', 'MarkerEdgeColor','none',...
    'MarkerFaceColor',[253,249,220]/255, 'MarkerFaceAlpha',.3)
scatter3(ax, xf(R2, T2 + pi), yf(R2, T2 + pi), zf(R2), 50,'Marker','o','MarkerEdgeColor','none',...
    'MarkerFaceColor',[231,217,129]./255, 'MarkerFaceAlpha',.95)
sLHdl=scatter3(ax, 0, 0, 2.21, 6000, 'o', 'MarkerFaceColor','w', 'MarkerEdgeColor','w', 'MarkerEdgeAlpha',0,'MarkerFaceAlpha', .05);

%% Draw the falling snow (绘制雪花)
sXYZ = rand(300, 3).*[4, 4, 4] - [2, 2, .3];
sZ = (rand([100, 1]).*12).^3 + 2;
sC = repmat([79,148,204]./255, [100,1]) + rand([100, 3]); sC(sC > 1) = 1;
sHdl1 = scatter3(ax, sXYZ(1:100,1), sXYZ(1:100,2), sXYZ(1:100,3), 'filled', ...
    'MarkerFaceAlpha',.04, 'MarkerEdgeAlpha',.1, 'CData',sC, 'SizeData',sZ);
sHdl2 = plot3(ax, sXYZ(101:200,1), sXYZ(101:200,2), sXYZ(101:200,3), '*', 'Color',[.8,.8,.8]);
sHdl3 = plot3(ax, sXYZ(201:300,1), sXYZ(201:300,2), sXYZ(201:300,3), '.', 'Color',[.6,.6,.6]);

v = 0;
while ishandle(ax)
    sXYZ(:,3) = sXYZ(:,3) - [.002.*ones(100,1); .01.*ones(100,1); .02.*ones(100,1)];
    sXYZ(sXYZ(:,3) < -.3, 3) = sXYZ(sXYZ(:,3) < -.3, 3) + 4;
    sHdl1.ZData = sXYZ(1:100,3); sHdl2.ZData = sXYZ(101:200,3); sHdl3.ZData = sXYZ(201:300,3);
    sLHdl.SizeData = 2000.*cos(v./180.*pi.*4) + 8000;
    v = v + 1; view(ax, [v, 10]); pause(1e-3); drawnow
end
    function T = xmasGift3D(ax, color)
        % Draw a Christmas gift box, return transform node (绘制圣诞礼物，返回变换节点)
        gold = [1.00 0.80 0.20];
        T = hgtransform('Parent', ax);
        h = gobjects(1, 12);
        h(1) = drawBox(ax, [0,0,-.2], [1.8,1.8,1.6], color);
        h(2) = drawBox(ax, [0,0,.75], [2.0,2.0,0.3], color./2);
        % Vertical ribbons on four sides (四侧面竖丝带)
        for s = [-1, 1]
            h(5 + s*2) = drawBox(ax, [0,s*0.905,-.2], [.15,.01,1.6], gold);
            h(6 + s*2) = drawBox(ax, [0,s*1.005,.75], [.15,.01,0.3], gold);
            h(7 + s*2) = drawBox(ax, [s*0.905,0,-.2], [.01,.15,1.6], gold);
            h(8 + s*2) = drawBox(ax, [s*1.005,0,.75], [.01,.15,0.3], gold);
        end
        % Cross ribbons on top (顶部十字飘带)
        h(11) = drawBox(ax, [0,0,.91], [2.05,0.15,.02], gold);
        h(12) = drawBox(ax, [0,0,.91], [0.15,2.05,.02], gold);
        set(h, 'Parent', T);
    end

    function h = drawBox(ax, c, s, col)
        % Draw a cuboid via patch (用 patch 绘制长方体)
        s = s / 2;
        V = c + [-s(1), -s(2), -s(3);  s(1), -s(2), -s(3);
                  s(1),  s(2), -s(3); -s(1),  s(2), -s(3);
                 -s(1), -s(2),  s(3);  s(1), -s(2),  s(3);
                  s(1),  s(2),  s(3); -s(1),  s(2),  s(3)];
        F = [1 2 3 4; 5 6 7 8; 1 2 6 5; 2 3 7 6; 3 4 8 7; 4 1 5 8];
        h = patch(ax, 'Vertices', V, 'Faces', F, ...
            'FaceColor', col, 'EdgeColor', 'k', 'LineWidth', .5);
    end
end