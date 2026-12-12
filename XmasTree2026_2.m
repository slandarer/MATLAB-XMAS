function XmasTree2026_2
close all; clc;
% By slandarer
fig = figure('Position',[20,80,600,800], ...
    'UserData',40 + [60,65,75,72,0,59,64,57,74,0,63,59,57,0,1,6,45,75,61,74,28,57,76,57,1,1]);
ax = axes('Parent',fig, 'Position',[0,0,1,1], 'XLim',[1,300], 'YLim',[1,400], ...
    'UserData',97 + [18,11,0,13,3,0,17,4,17], 'NextPlot','add', ...
    'DataAspectRatio',[1,1,1], 'XColor','none', 'YColor','none', 'ZColor','none');

wish = 'Merry Christmas xxx';
method = 1;  % 1 / 2

if method == 1
    tFig = figure('Units','normalized', 'Position',[.01,.5, .96, .2]);
    tAx = axes('Parent',tFig, 'Position',[0,0,1,1], 'NextPlot','add', ...
        'XColor','none', 'YColor','none', 'XLim',[-1,1], 'YLim',[0,1], ...
        'UserData',97 + [18,11,0,13,3,0,17,4,17]);
    tTxt = text(tAx, 0, .5, 'slandarer', 'FontSize',100, 'FontWeight','bold', ...
        'FontName','华文宋体', 'HorizontalAlignment','center' );
    if ~exist('temp_txt', 'dir'), mkdir('temp_txt'); end
    if ~exist(['.\temp_txt\',wish,'.png'], 'file')
        tTxt.String = wish;
        saveas(tFig, ['.\temp_txt\',wish,'.png']);
    end
    close(tFig);
    img = imread(['.\temp_txt\',wish,'.png']);
    L = any(img(:,:,1) < 250, 1);
    l1 = find(L, 1, 'first');
    l2 = find(L, 1, 'last');
    img = img(:, l1:l2, :);
    w = round(40./size(img, 1).*size(img, 2));
    img = imresize(flipud(img), [40, w]);
    img = double(img(:, :, 1))./255 < .5;
else
    annotation(fig,'textbox',[0,.02,1,.09], 'Color',[.04,.06,.14], 'String','wish',...
        'HorizontalAlignment','center', 'FontWeight','bold', 'FontSize',48,...
        'FontName','华文宋体', 'FontAngle','italic', 'FitBoxToText','off','EdgeColor','none');
end

% Color palette (配色表)
CL = [ ...
    .04,.06,.14;   % 1 Dark blue background (背景深蓝)
    .43,.50,.80;   % 2 Purple background (背景紫)
    .08,.28,.12;   % 3 Dark green (深绿)
    .14,.48,.22;   % 4 Mid green (中绿)
    .36,.72,.40;   % 5 Bright green (亮绿)
    .45,.24,.10;   % 6 Brown (棕)
    .30,.15,.15;   % 7 Dark brown (深棕)
    1.0,.78,.20;   % 8 Gold (金)
    .85,.15,.17;   % 9 Red (红)
    .22,.40,.75;   % 10 Blue (蓝)
    .97,.98,1.0;   % 11 Snow white (雪白)
    ];

M = ones(400, 300);
[X, Y] = meshgrid(1:300, 1:400);
% Draw background (绘制背景)
bayer = [ ...
           0,32, 8,40, 2,34,10,42;
          48,16 56,24,50,18,58,26;
          12,44, 4,36,14,46, 6,38;
          60,28,52,20,62,30,54,22;
           3,35,11,43, 1,33, 9,41;
          51,19,59,27,49,17,57,25;
          15,47, 7,39,13,45, 5,37;
          63,31,55,23,61,29,53,21;
        ]./64;
[Xg, Yg] = meshgrid(1:300, 1:350);
B = bayer(mod(Yg, 8) + 1 + mod(Xg, 8) * 8);
t = (Yg + 0.5) / 350; 
P = ones(350, 300);
P(t > B) = 2;
M(51:400, :) = P;
M(1:50, :) = 11;

if method == 1
tM = M(1:40, (1:w) - round(w/2) + 150);
tM(img) = 1;
M(1:40, (1:w) - round(w/2) + 150) = tM;
end

% Draw tree trunk (绘制树干)
M(41:100, 150 + (-10:10)) = 6;
M(41:100, 150 + (4:10)) = 7;

% Draw tree foliage (绘制树叶)
X0 = (X - 150.5)./149.5;
% Y0 = (Y - 200.5)./199.5;
R = (mod(linspace(6, 0, 400), 1).*.8 + .3).*linspace(1, -.2, 400);
Blr = (abs(X0) < repmat(R.', [1,300])) & (Y > 80) & (X0 > 0); M(Blr) = 3;
Bll = (abs(X0) < repmat(R.', [1,300])) & (Y > 80) & (X0 < 0); M(Bll) = 5;
Blc = (abs(X0) < repmat(R.'.*.5, [1,300])) & (Y > 80); M([Blc(6:end, :); Blc(1:5, :)]) = 4;


% Draw star (绘制星星)
[Xs, Ys] = meshgrid(linspace(-1, 1, 35));
Rs = mod(1:11, 2).*.6 + .4;
Ts = linspace(pi/2, 2*pi + pi/2, 11);
Xp = Rs .* cos(Ts);
Yp = Rs .* sin(Ts);
Ms = inpolygon(Xs, Ys, Xp, Yp);
tM = M((1:35) + 320, (1:35) + 132);
tM(Ms) = 8;
M((1:35) + 320, (1:35) + 132) = tM;

% Star rays (星光射线)
Tl = (0 : 12) * (2*pi / 13);
rl  = linspace(19, 35, 200);
[TH, Rl] = meshgrid(Tl, rl);
Xl = round(41 + Rl.*cos(TH));
Yl = round(41 + Rl.*sin(TH));
ok = Xl >= 1 & Xl <= 81 & Yl >= 1 & Yl <= 81;
Ml = zeros(81, 81);
Ml(sub2ind([81 81], Yl(ok), Xl(ok))) = 1;

% Snowflake template (雪花模板)
Msn = [ ...
    0,0,0,0,0,0,0,1,0,0,0,0,0,0,0;
    0,0,0,0,0,0,0,1,0,0,0,0,0,0,0;
    0,0,0,0,1,0,0,1,0,0,1,0,0,0,0;
    0,0,0,0,0,1,0,1,0,1,0,0,0,0,0;
    0,0,0,0,0,0,1,1,1,0,0,0,0,0,0;
    0,1,0,0,0,0,0,1,0,0,0,0,0,1,0;
    0,0,1,0,0,0,0,1,0,0,0,0,1,0,0;
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1;
    0,0,1,0,0,0,0,1,0,0,0,0,1,0,0;
    0,1,0,0,0,0,0,1,0,0,0,0,0,1,0;
    0,0,0,0,0,0,1,1,1,0,0,0,0,0,0;
    0,0,0,0,0,1,0,1,0,1,0,0,0,0,0;
    0,0,0,0,1,0,0,1,0,0,1,0,0,0,0;
    0,0,0,0,0,0,0,1,0,0,0,0,0,0,0;
    0,0,0,0,0,0,0,1,0,0,0,0,0,0,0];

snPB = [randi(300 - 15, [20,1]), randi([50, 400 - 15], [20,1])];
snPS = [randi([2, 299], [20,1]), randi([50, 399], [20,1])];


% Draw full image (绘制全图)
baseM = M; 
imgHdl = image(ax, idx2rgb(M, CL));

xf = @(R, T) cos(T).*R + 150;
yf = @(R, T) sin(T).*R;
zf = @(R) 320 - 240.*R./90 ;

F = 0;
while ishandle(ax)
    F = F + 1;
    M = baseM;

    % Draw light garland (绘制灯带)
    T1 = linspace(0, 2.5*2*pi, 200) - F.*pi./20;
    R1 = 90.*sqrt(linspace(.01, 1, 200));
    Xl1 = xf(R1, T1); Yl1 = yf(R1, T1); Zl1 = zf(R1);
    Xl1 = Xl1(Yl1 > 0); Zl1 = Zl1(Yl1 > 0);
    Xl2 = xf(R1, T1 + pi); Yl2 = yf(R1, T1 + pi); Zl2 = zf(R1);
    Xl2 = Xl2(Yl2 > 0); Zl2 = Zl2(Yl2 > 0);
    for k = 1:length(Xl1)
        x = round(Xl1(k)); y = round(Zl1(k));
        if M(y, x) > 2
            M(y, x) = 8;
        end
    end
    for k = 1:length(Xl2)
        x = round(Xl2(k)); y = round(Zl2(k));
        if M(y, x) > 2
            M(y, x) = 8;
        end
    end
    T2 = linspace(0, 2.5*2*pi, 50) - F.*pi./20;
    R2 = 90.*sqrt(linspace(.01, 1, 50));
    Xl1 = xf(R2, T2); Yl1 = yf(R2, T2); Zl1 = zf(R2);
    Xl1 = Xl1(Yl1 > 0); Zl1 = Zl1(Yl1 > 0);
    Xl2 = xf(R2, T2 + pi); Yl2 = yf(R2, T2 + pi); Zl2 = zf(R2);
    Xl2 = Xl2(Yl2 > 0); Zl2 = Zl2(Yl2 > 0);
    for k = 1:length(Xl1)
        cl = mod(k-1, 3) + 8;
        x = round(Xl1(k)); y = round(Zl1(k));
        if M(y, x) > 2
            M((-2:2) + y, (-2:2) + x) = cl;
        end
    end
    for k = 1:length(Xl2)
        cl = mod(k-1, 3) + 8;
        x = round(Xl2(k)); y = round(Zl2(k));
        if M(y, x) > 2
            M((-2:2) + y, (-2:2) + x) = cl;
        end
    end

    % Draw star rays (绘制星光)
    if mod(F, 5) < 3
        tM = M((1:81) + 298, (1:81) + 109);
        tM(Ml == 1) = 8;
        M((1:81) + 298, (1:81) + 109) = tM;
    end

    snPB(:, 2) = snPB(:, 2) - 4;
    snPB(snPB(:, 2) < 45, 2) = 400 - 15;

    snPS(:, 2) = snPS(:, 2) - 10;
    snPS(snPS(:, 2) < 45, 2) = 399;

    % Draw snowflakes (绘制雪花)
    for k = 1:size(snPB, 1)
        tM = M((1:15) + round(snPB(k, 2)), (1:15) + round(snPB(k, 1)));
        tM(Msn == 1) = 11;
        M((1:15) + round(snPB(k, 2)), (1:15) + round(snPB(k, 1))) = tM;
    end
    for k = 1:size(snPS, 1)
        M((-1:1) + round(snPS(k, 2)), (-1:1) + round(snPS(k, 1))) = 11;
    end



    imgHdl.CData = idx2rgb(M, CL);
    pause(.3)
end


    function RGB = idx2rgb(P, CM)
        % Index matrix to RGB (索引矩阵转 RGB)
        RGB = reshape(CM(P(:), :), [size(P), 3]);
    end
end