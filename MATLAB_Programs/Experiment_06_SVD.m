clc;
clear;
close all;

% Experiment 6: Singular Value Decomposition (SVD) of a matrix

A = [1 2 3; 4 5 6; 7 8 10];

disp('Matrix A:');
disp(A);

[U, S, V] = svd(A);

disp('U matrix:');
disp(U);
disp('S matrix:');
disp(S);
disp('V matrix:');
disp(V);

s = diag(S);
disp('Singular values:');
disp(s);
fprintf('Rank of A = %d (number of non-zero singular values)\n', rank(A));

% Verification: A should equal U*S*V'
disp('Check  A - U*S*V''  (zero matrix means verified):');
disp(A - U*S*V');