clc;
clear;
close all;

% Experiment 7: Mean, median, mode, range, variance and
% standard deviation of a data set

data = [65 70 72 68 75 70 66 70 74 69 72 70 67 71 70 73 68 70 72 74];

disp('Data (marks of 20 students):');
disp(data);

m  = mean(data);
md = median(data);
rg = max(data) - min(data);
v  = var(data);
s  = std(data);

% Mode: the value that occurs most often
vals = unique(data);
maxc = 0;
mo   = data(1);
for i = 1:length(vals)
    c = sum(data == vals(i));
    if c > maxc
        maxc = c;
        mo = vals(i);
    end
end

fprintf('Mean                = %.4f\n', m);
fprintf('Median              = %.4f\n', md);
fprintf('Mode                = %d\n', mo);
fprintf('Range               = %d\n', rg);
fprintf('Variance            = %.4f\n', v);
fprintf('Standard deviation  = %.4f\n', s);