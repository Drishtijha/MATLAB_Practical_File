clc;
clear;
close all;

% Experiment 12: Linear programming problem by simplex method
% Maximise  Z = 4*x1 + 5*x2
% subject to  x1 + 2*x2 <= 8 ,  3*x1 + 2*x2 <= 12 ,  x1,x2 >= 0
% (simplex tableau written with basic MATLAB commands only)

c   = [4 5];
A   = [1 2; 3 2];
b   = [8; 12];

% Standard form with slack variables s1, s2:
%   x1 + 2x2 + s1 = 8 ;  3x1 + 2x2 + s2 = 12 ;  Z - 4x1 - 5x2 = 0
T = [A eye(2) b; -c 0 0 0];
basis = [3 4];            % slacks are basic at the start
names = {'x1', 'x2', 's1', 's2'};

disp('Initial tableau:');
disp(T);

% Simplex iterations
while true
    [zc, col] = min(T(end, 1:end-1));   % entering variable
    if zc >= 0
        break;                          % optimal tableau reached
    end
    % Minimum ratio test: leaving variable
    row = 1;
    minr = inf;
    for i = 1:2
        if T(i,col) > 0 && T(i,end)/T(i,col) < minr
            minr = T(i,end)/T(i,col);
            row = i;
        end
    end
    % Pivot: make T(row,col) = 1 and clear its column
    T(row,:) = T(row,:) / T(row,col);
    for i = 1:size(T,1)
        if i ~= row
            T(i,:) = T(i,:) - T(i,col) * T(row,:);
        end
    end
    old = basis(row);            % variable leaving the basis
    basis(row) = col;
    fprintf('Iteration: %s enters, %s leaves\n', names{col}, names{old});
    disp(T);
end

% Read the solution from the final tableau
x = zeros(2,1);
for i = 1:2
    if basis(i) <= 2
        x(basis(i)) = T(i,end);
    end
end
Z = T(end,end);

fprintf('Optimal solution: x1 = %.4f , x2 = %.4f\n', x(1), x(2));
fprintf('Maximum Z = %.4f\n', Z);