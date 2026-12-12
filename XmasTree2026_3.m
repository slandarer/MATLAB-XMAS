function XmasTree2026_3
close all; clc;
% By slandarer
fig = figure('Position',[20,30,720,960], 'Color',[.04,.06,.14], ...
    'UserData',40 + [60,65,75,72,0,59,64,57,74,0,63,59,57,0,1,6,45,75,61,74,28,57,76,57,1,1]);
ax = axes('Parent',fig, 'Position',[0,0,1,1], 'XLim',[1,75], 'YLim',[1,100], ...
    'UserData',97 + [18,11,0,13,3,0,17,4,17], 'NextPlot','add', 'Color',[.04,.06,.14], ...
    'DataAspectRatio',[1,1,1], 'XColor','none', 'YColor','none', 'ZColor','none');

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

M = ones(100, 75);
[X, Y] = meshgrid(1:75, 1:100);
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
[Xg, Yg] = meshgrid(1:75, 1:88);
B = bayer(mod(Yg, 8) + 1 + mod(Xg, 8) * 8);
t = (Yg + 0.5) / 88;
P = ones(88, 75);
P(t > B) = 2;
M(13:100, :) = P;
M(1:12, :) = 11;

% Draw tree trunk (绘制树干)
M(10:25, 38 + (-2:2)) = 6;
M(10:25, 38 + (1:2))  = 7;

% Draw tree foliage (绘制树叶)
X0 = (X - 38)./37;
R = (mod(linspace(6, 0, 100), 1).*.8 + .3).*linspace(1, -.2, 100);
Blr = (abs(X0) < repmat(R.', [1,75])) & (Y > 20) & (X0 > 0); M(Blr) = 3;
Bll = (abs(X0) < repmat(R.', [1,75])) & (Y > 20) & (X0 < 0); M(Bll) = 5;
Blc = (abs(X0) < repmat(R.'.*.5, [1,75])) & (Y > 20); M([Blc(2:end, :); Blc(1:1, :)]) = 4;

% Draw star (绘制星星)
[Xs, Ys] = meshgrid(linspace(-1, 1, 9));
Rs = mod(1:11, 2).*.6 + .4;
Ts = linspace(pi/2, 2*pi + pi/2, 11);
Xp = Rs .* cos(Ts);
Yp = Rs .* sin(Ts);
Ms = inpolygon(Xs, Ys, Xp, Yp);
tM = M((1:9) + 79, (1:9) + 33);
tM(Ms) = 8;
M((1:9) + 79, (1:9) + 33) = tM;

% Star rays (星光射线)
Tl = (0 : 9) * (2*pi / 9);
rl  = linspace(5, 8.75, 100);
[TH, Rl] = meshgrid(Tl, rl);
Xl = round(11 + Rl.*cos(TH));
Yl = round(11 + Rl.*sin(TH));
ok = Xl >= 1 & Xl <= 21 & Yl >= 1 & Yl <= 21;
Ml = zeros(21, 21);
Ml(sub2ind([21 21], Yl(ok), Xl(ok))) = 1;

snPB = [randi([2, 73], [20,1]), randi([13, 98], [20,1])];
snPS = [randi([1, 74], [20,1]), randi([13, 99], [20,1])];


% Draw full image (绘制全图)
baseM = M; 

chars = 'MERRYCHIRSTMAS';
H = size(M, 1);  W = size(M, 2)*2;
n = numel(chars);

baseMC = repmat(' ', H, W);
for r = 1:H
    off = mod(r-1, n);    
    idx = mod((0:W-1) + off, n) + 1;
    baseMC(r, :) = chars(idx);
end

txtHdls = gobjects(1, 11);
for k = 2:11
    tMC = baseMC;
    tB = flipud(reshape([M ~= k; M ~= k], [H, W]));
    tMC(tB) = ' ';
    txtHdls(k) = text(ax, mean(ax.XLim), mean(ax.YLim), tMC, 'Color',CL(k,:), ...
        'FontSize',6, 'FontWeight','bold', 'FontName','Consolas', ...
        'HorizontalAlignment','center', 'VerticalAlignment','middle');

end

xf = @(R, T) cos(T).*R + 38;
yf = @(R, T) sin(T).*R;
zf = @(R) 80 - 240.*R./90;

F = 0;
while ishandle(ax)
    F = F + 1;
    M = baseM;
    % Draw light garland - small bulbs (绘制灯带-小灯)
    T1 = linspace(0, 2.5*2*pi, 200) - F.*pi./20;
    R1 = 22.*sqrt(linspace(.01, 1, 200));
    Xl1 = xf(R1, T1); Yl1 = yf(R1, T1); Zl1 = zf(R1);
    Xl1 = Xl1(Yl1 > 0); Zl1 = Zl1(Yl1 > 0);
    Xl2 = xf(R1, T1 + pi); Yl2 = yf(R1, T1 + pi); Zl2 = zf(R1);
    Xl2 = Xl2(Yl2 > 0); Zl2 = Zl2(Yl2 > 0);
    for k = 1:length(Xl1)
        x = round(Xl1(k)); y = round(Zl1(k));
        if y >= 1 && y <= 100 && x >= 1 && x <= 75 && M(y, x) > 2
            M(y, x) = 8;
        end
    end
    for k = 1:length(Xl2)
        x = round(Xl2(k)); y = round(Zl2(k));
        if y >= 1 && y <= 100 && x >= 1 && x <= 75 && M(y, x) > 2
            M(y, x) = 8;
        end
    end

    % Draw light garland - large bulbs (绘制灯带-大灯)
    T2 = linspace(0, 2.5*2*pi, 50) - F.*pi./20;
    R2 = 22.*sqrt(linspace(.01, 1, 50));
    Xl1 = xf(R2, T2); Yl1 = yf(R2, T2); Zl1 = zf(R2);
    Xl1 = Xl1(Yl1 > 0); Zl1 = Zl1(Yl1 > 0);
    Xl2 = xf(R2, T2 + pi); Yl2 = yf(R2, T2 + pi); Zl2 = zf(R2);
    Xl2 = Xl2(Yl2 > 0); Zl2 = Zl2(Yl2 > 0);
    for k = 1:length(Xl1)
        cl = mod(k-1, 3) + 8;
        x = round(Xl1(k)); y = round(Zl1(k));
        if M(y, x) > 2
            M((0:1) + y, (0:1) + x) = cl;
        end
    end
    for k = 1:length(Xl2)
        cl = mod(k-1, 3) + 8;
        x = round(Xl2(k)); y = round(Zl2(k));
        if M(y, x) > 2
            M((0:1) + y, (0:1) + x) = cl;
        end
    end

    % Draw star rays (绘制星光)
    if mod(F, 5) < 3
        tM = M((1:21) + 73, (1:21) + 27);
        tM(Ml == 1) = 8;
        M((1:21) + 73, (1:21) + 27) = tM;
    end

    snPB(:, 2) = snPB(:, 2) - 1;
    snPB(snPB(:, 2) < 11, 2) = 97;

    snPS(:, 2) = snPS(:, 2) - 3;
    snPS(snPS(:, 2) < 11, 2) = 99;

    % Draw snowflakes (绘制雪花)
    for k = 1:size(snPB, 1)
        yy = round(snPB(k, 2));  xx = round(snPB(k, 1));
        M((0:1) + yy, (0:1) + xx) = 11;
    end
    for k = 1:size(snPS, 1)
        yy = round(snPS(k, 2));  xx = round(snPS(k, 1));
        M(yy, xx) = 11;
    end

    for kk = 2:11
        tMC = baseMC;
        if kk == 8
            tMC(:,:) = '*';
        end
        if kk == 2
            tMC(:,:) = '+';
        end
        if kk == 11
            tMC(:,:) = 'o';
        end
        tB = flipud(reshape([M ~= kk; M ~= kk], [H, W]));
        tMC(tB) = ' ';
        set(txtHdls(kk), 'String', tMC);
    end
    pause(.5)
end
end