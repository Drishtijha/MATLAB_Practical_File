clc;
clear;
close all;

% Experiment 15: CPM network - earliest/latest times,
% critical path and project duration

name = {'A','B','C','D','E','F','G'};
dur  = [4 3 5 6 2 4 3];        % duration of each activity

% Predecessor matrix (0 = no predecessor)
P = [0 0 0; 1 0 0; 1 0 0; 2 0 0; 3 0 0; 4 5 0; 6 0 0];

% Forward pass: earliest start ES and earliest finish EF
ES = zeros(1,7);
EF = zeros(1,7);
for i = 1:7
    for j = 1:2
        if P(i,j) > 0
            ES(i) = max(ES(i), EF(P(i,j)));
        end
    end
    EF(i) = ES(i) + dur(i);
end
T = max(EF);                    % project duration

% Backward pass: latest finish LF and latest start LS
LF = T * ones(1,7);
LS = zeros(1,7);
for i = 7:-1:1
    for j = 1:7
        if any(P(j,:) == i)
            LF(i) = min(LF(i), LS(j));
        end
    end
    LS(i) = LF(i) - dur(i);
end
slack = LS - ES;
crit  = find(slack < 1e-9);

disp('Activity table:');
fprintf('%-4s %6s %6s %6s %6s %6s %6s\n', ...
        'Act', 'Dur', 'ES', 'EF', 'LS', 'LF', 'Slack');
for i = 1:7
    fprintf('%-4s %6d %6d %6d %6d %6d %6d\n', ...
            name{i}, dur(i), ES(i), EF(i), LS(i), LF(i), slack(i));
end

path = '';
for i = crit
    path = [path name{i} ' -> '];
end
fprintf('Critical path : %s\n', path);
fprintf('Project duration = %d days\n', T);

% Network diagram (activity-on-node: circle = activity, arrow = precedence)
X = [0 1.2 1.2 2.4 2.4 3.6 4.8];
Y = [0 0.7 -0.7 1.2 -0.7 0.2 0];
figure;
hold on;
th = 0:0.1:2*pi;
for i = 1:7
    for j = 1:2
        if P(i,j) > 0
            k = P(i,j);
            ux = X(i)-X(k);  uy = Y(i)-Y(k);
            L  = sqrt(ux^2 + uy^2);
            ux = ux/L;       uy = uy/L;
            sx = X(k) + 0.22*ux;  sy = Y(k) + 0.22*uy;
            ex = X(i) - 0.22*ux;  ey = Y(i) - 0.22*uy;
            if slack(i) < 1e-9 && slack(k) < 1e-9
                col = 'r';                       % critical arrow
            else
                col = 'b';
            end
            plot([sx ex], [sy ey], '-', 'Color', col, 'LineWidth', 1.3);
            hx = ex - 0.14*ux;  hy = ey - 0.14*uy;
            fill([ex hx-uy*0.06 hx+uy*0.06], ...
                 [ey hy+ux*0.06 hy-ux*0.06], col, 'EdgeColor', 'none');
        end
    end
end
for i = 1:7
    if slack(i) < 1e-9
        ccol = 'r';
    else
        ccol = 'k';
    end
    plot(X(i) + 0.22*cos(th), Y(i) + 0.22*sin(th), '-', 'Color', ccol, ...
         'LineWidth', 1.3);
    text(X(i), Y(i)+0.07, name{i}, 'HorizontalAlignment', 'center', ...
         'FontSize', 10, 'Color', ccol);
    text(X(i), Y(i)-0.13, sprintf('d=%d', dur(i)), ...
         'HorizontalAlignment', 'center', 'FontSize', 8, 'Color', ccol);
end
title('CPM network (red = critical path)');
axis equal;
axis off;