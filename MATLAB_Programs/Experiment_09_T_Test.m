clc;
clear;
close all;

% Experiment 9: Hypothesis testing - one sample t-test
% (With the Statistics Toolbox the same test is one line:
%  [h, p] = ttest(data, mu0) )

data = [12.1 11.8 12.4 12.0 11.5 12.6 11.9 12.2 12.5 11.7];
mu0   = 11.5;      % hypothesised population mean
alpha = 0.05;      % level of significance

n = length(data);
m = mean(data);
s = std(data);

% t statistic:  t = (mean - mu0) / (s / sqrt(n))
t  = (m - mu0) / (s / sqrt(n));
df = n - 1;

% Two-tailed p-value of the t distribution (numerical integration)
f = @(t) gamma((df+1)/2) / (sqrt(df*pi)*gamma(df/2)) ...
        * (1 + t.^2/df).^(-(df+1)/2);
pval = 2 * quadgk(f, abs(t), Inf);

fprintf('Sample mean = %.4f ,  sample s = %.4f ,  n = %d\n', m, s, n);
fprintf('t statistic = %.4f  with df = %d\n', t, df);
fprintf('p-value (two tailed) = %.6f\n', pval);

if pval < alpha
    fprintf('p-value < %.2f : reject H0 - the mean differs from %.2f.\n', ...
            alpha, mu0);
else
    fprintf('p-value >= %.2f : H0 is accepted - no significant difference.\n', ...
            alpha);
end