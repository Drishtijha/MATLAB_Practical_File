clc;
clear;
close all;

% Experiment 11: Linear programming problem by graphical method
% Maximise  Z = 3*x1 + 5*x2
% subject to  x1 <= 4 ,  2*x2 <= 12 ,  3*x1 + 2*x2 <= 18 ,  x1,x2 >= 0

c   = [3 5];              % objective coefficients
G   = [1 0; 0 2; 3 2];    % constraint coefficients
rhs = [4; 12; 18];        % right hand sides

% Corner points: intersection of every pair of constraint lines
% (the two axes x1 = 0 and x2 = 0 are added as extra lines)
lines = [G rhs; 1 0 0; 0 1 0];
V = [];
for i = 1:size(lines,1)-1
    for j = i+1:size(lines,1)
        M = [lines(i,1:2); lines(j,1:2)];
        if abs(det(M)) > 1e-9
            pt = M \ lines([i j],3);
            ok = (pt(1) >= 0) && (pt(2) >= 0);      % non-negativity
            for q = 1:3                             % all constraints
                if G(q,:) * pt > rhs(q) + 1e-9
                    ok = false;
                end
            end
            if ok
                V = [V; pt'];
            end
        end
    end
end
V = unique(V, 'rows');             % remove duplicate points

% Evaluate the objective at every corner point
disp('Corner points and their Z values:');
best = -inf;
for i = 1:size(V,1)
    z = c * V(i,:)';
    fprintf('Point (%.2f, %.2f) : Z = %.2f\n', V(i,1), V(i,2), z);
    if z > best
        best = z;
        bp = V(i,:);
    end
end
fprintf('Optimum: x1 = %.2f , x2 = %.2f , Z = %.2f\n', bp(1), bp(2), best);

% Graph: feasible region, constraint lines and iso-profit line
figure;
cen = mean(V);
ang = atan2(V(:,2)-cen(2), V(:,1)-cen(1));
[~, ord] = sort(ang);
fill(V(ord,1), V(ord,2), [0.80 0.90 1.00]);   % shade feasible region
hold on;
plot([4 4], [0 7], 'k', 'LineWidth', 1.5);          % x1 = 4
plot([0 5], [6 6], 'k', 'LineWidth', 1.5);          % x2 = 6
plot([0 6], [9 0], 'k', 'LineWidth', 1.5);          % 3x1 + 2x2 = 18
xs = 0:0.05:7;
plot(xs, (best - c(1)*xs)/c(2), 'g--', 'LineWidth', 1.2);  % iso-profit
plot(bp(1), bp(2), 'ro', 'MarkerSize', 9, 'MarkerFaceColor', 'r');
grid on;
xlabel('x1');
ylabel('x2');
title('Feasible region and optimum point');
legend('Feasible region', 'x1 = 4', 'x2 = 6', '3x1+2x2 = 18', ...
       'Iso-profit line', 'Optimum', 'Location', 'northwest');