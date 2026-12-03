clc;
clear;
close all;

% Experiment 8: Binomial, Poisson and normal distributions

n   = 12;            % binomial: number of trials
p   = 0.5;           % binomial: probability of success
lam = 6;             % Poisson parameter
mu  = 6;             % normal mean
sig = sqrt(3);       % normal standard deviation

k = 0:n;

% Binomial probability  P(X = k) = nCk * p^k * (1-p)^(n-k)
pbin = factorial(n) ./ (factorial(k) .* factorial(n-k)) ...
       .* p.^k .* (1-p).^(n-k);

% Poisson probability  P(X = k) = e^-lam * lam^k / k!
ppoi = exp(-lam) * lam.^k ./ factorial(k);

% Normal density on a fine grid
x    = -1:0.05:n+1;
pnor = 1/(sig*sqrt(2*pi)) * exp(-(x-mu).^2 / (2*sig^2));

figure;
stem(k, pbin, 'b');
hold on;
stem(k, ppoi, 'r');
plot(x, pnor, 'k', 'LineWidth', 1.5);
grid on;
title('Binomial, Poisson and Normal distributions');
xlabel('x');
ylabel('Probability / Density');
legend('Binomial (n=12, p=0.5)', 'Poisson (\lambda=6)', 'Normal (\mu=6, \sigma=sqrt(3))');

% Characteristics of the three distributions
fprintf('Binomial : mean = %.2f , variance = %.2f\n', n*p, n*p*(1-p));
fprintf('Poisson  : mean = %.2f , variance = %.2f\n', lam, lam);
fprintf('Normal   : mean = %.2f , variance = %.2f\n', mu, sig^2);