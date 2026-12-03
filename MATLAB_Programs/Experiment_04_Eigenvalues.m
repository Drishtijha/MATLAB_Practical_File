clc;
clear;
close all;

% Experiment 4: Eigenvalues and eigenvectors of a matrix

A = [2 -1 0; -1 2 -1; 0 -1 2];

disp('Matrix A:');
disp(A);

[V, D] = eig(A);
lam = diag(D);

disp('Eigenvalues:');
disp(lam);

disp('Eigenvectors (columns of V):');
disp(V);

% Verification: A*v = lambda*v for every eigenpair
disp('Check  A*V - V*D  (zero matrix means verified):');
disp(A*V - V*D);