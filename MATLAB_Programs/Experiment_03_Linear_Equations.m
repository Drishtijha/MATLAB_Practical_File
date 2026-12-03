clc;
clear;
close all;

% Experiment 3: Solving a system of linear equations
% Gaussian elimination and matrix inverse methods

A = [2 1 -1; 1 -3 2; 3 2 1];
b = [5; -7; 6];

disp('Matrix A:');
disp(A);
disp('Vector b:');
disp(b);

n = length(b);
Ao = A;      % keep a copy for the inverse method
bo = b;

% Method 1: Gaussian elimination
% Forward elimination
for k = 1:n-1
    for i = k+1:n
        f = A(i,k) / A(k,k);
        A(i,:) = A(i,:) - f * A(k,:);
        b(i) = b(i) - f * b(k);
    end
end
disp('Upper triangular form of A:');
disp(A);

% Back substitution
x = zeros(n, 1);
x(n) = b(n) / A(n,n);
for i = n-1:-1:1
    x(i) = (b(i) - A(i,i+1:n) * x(i+1:n)) / A(i,i);
end
disp('Solution by Gaussian elimination:');
disp(x);

% Method 2: Matrix inverse method  x = A^-1 * b
x2 = inv(Ao) * bo;
disp('Solution by inverse method:');
disp(x2);