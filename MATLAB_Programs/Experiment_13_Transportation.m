clc;
clear;
close all;

% Experiment 13: Transportation problem
% 3 sources and 3 destinations, balanced (total supply = total demand = 120)

c = [5 3 9; 7 4 8; 8 5 8];   % transportation cost matrix
s = [40; 30; 50];            % supply at each source
d = [30 50 40];              % demand at each destination

% Step 1: initial allocation by the North-West Corner Rule
alloc = zeros(3, 3);
i = 1;
j = 1;
while i <= 3 && j <= 3
    t = min(s(i), d(j));
    alloc(i,j) = t;
    s(i) = s(i) - t;
    d(j) = d(j) - t;
    if s(i) == 0
        i = i + 1;
    else
        j = j + 1;
    end
end
disp('Initial allocation (North-West Corner Rule):');
disp(alloc);
fprintf('Initial total cost = %d\n', sum(alloc(:) .* c(:)));

% Step 2: MODI (u-v) test - for every occupied cell  u(i) + v(j) = c(i,j)
u = nan(3,1);
v = nan(1,3);
u(1) = 0;
for it = 1:10
    for i = 1:3
        for j = 1:3
            if alloc(i,j) > 0
                if ~isnan(u(i)) && isnan(v(j))
                    v(j) = c(i,j) - u(i);
                elseif isnan(u(i)) && ~isnan(v(j))
                    u(i) = c(i,j) - v(j);
                end
            end
        end
    end
end

% Opportunity cost (delta) of all cells
delta = c - u * ones(1,3) - ones(3,1) * v;
disp('Opportunity cost matrix (delta):');
disp(delta);

if min(delta(alloc == 0)) >= 0
    disp('All delta values of empty cells are >= 0,');
    disp('therefore the initial allocation is already OPTIMAL.');
else
    disp('A negative delta exists: a stepping-stone iteration is required.');
end
fprintf('Optimal total cost = %d\n', sum(alloc(:) .* c(:)));