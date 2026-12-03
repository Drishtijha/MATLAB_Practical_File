clc;
clear;
close all;

% Experiment 14: PERT network - expected times, project duration,
% critical path and probability of completion

name = {'A','B','C','D','E','F','G','H'};
a = [2 3 4 5 2 3 3 2];        % optimistic time
m = [5 6 5 8 4 6 6 5];        % most likely time
b = [8 9 12 11 6 15 9 8];     % pessimistic time

% Expected time and variance of each activity
te  = (a + 4*m + b) / 6;
var = ((b - a) / 6).^2;

% Predecessor matrix (0 = no predecessor)
P = [0 0 0; 1 0 0; 1 0 0; 2 0 0; 2 0 0; 3 0 0; 4 5 0; 6 7 0];

% Forward pass: earliest start ES and earliest finish EF
ES = zeros(1,8);
EF = zeros(1,8);
for i = 1:8
    for j = 1:3
        if P(i,j) > 0
            ES(i) = max(ES(i), EF(P(i,j)));
        end
    end
    EF(i) = ES(i) + te(i);
end
T = max(EF);                       % expected project duration

% Backward pass: latest finish LF and latest start LS
LF = T * ones(1,8);
LS = zeros(1,8);
for i = 8:-1:1
    for j = 1:8
        if any(P(j,:) == i)
            LF(i) = min(LF(i), LS(j));
        end
    end
    LS(i) = LF(i) - te(i);
end
slack = LS - ES;
crit  = find(slack < 1e-9);        % critical activities

disp('Activity table:');
fprintf('%-4s %6s %6s %6s %6s %6s %6s\n', ...
        'Act', 'te', 'ES', 'EF', 'LS', 'LF', 'Slack');
for i = 1:8
    fprintf('%-4s %6.2f %6.2f %6.2f %6.2f %6.2f %6.2f\n', ...
            name{i}, te(i), ES(i), EF(i), LS(i), LF(i), slack(i));
end

path = '';
for i = crit
    path = [path name{i} ' -> '];
end
fprintf('Critical path : %s\n', path);
fprintf('Expected project duration = %g days\n', T);

% Probability of finishing by day 32 (normal approximation)
vc = sum(var(crit));
z  = (32 - T) / sqrt(vc);
prob = 0.5 * (1 + erf(z / sqrt(2)));
fprintf('Variance of critical path = %g ,  P(T <= 32) = %.4f\n', vc, prob);

% Network diagram (activity-on-node: circle = activity, arrow = precedence)
X = [0 1.3 1.3 2.6 2.6 2.6 3.9 5.2];
Y = [0 0.8 -0.8 1.4 0.2 -1.0 0.8 0];
figure;
hold on;
th = 0:0.1:2*pi;
for i = 1:8
    for j = 1:3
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
for i = 1:8
    if slack(i) < 1e-9
        ccol = 'r';
    else
        ccol = 'k';
    end
    plot(X(i) + 0.22*cos(th), Y(i) + 0.22*sin(th), '-', 'Color', ccol, ...
         'LineWidth', 1.3);
    text(X(i), Y(i)+0.07, name{i}, 'HorizontalAlignment', 'center', ...
         'FontSize', 10, 'Color', ccol);
    text(X(i), Y(i)-0.13, sprintf('te=%.0f', te(i)), ...
         'HorizontalAlignment', 'center', 'FontSize', 8, 'Color', ccol);
end
title('PERT network (red = critical path)');
axis equal;
axis off;