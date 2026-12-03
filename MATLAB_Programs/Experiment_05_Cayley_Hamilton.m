clc;
clear;
close all;

% Experiment 5: Verification of the Cayley-Hamilton theorem

A = [1 2 3; 0 1 4; 5 6 0];

disp('Matrix A:');
disp(A);

% Characteristic polynomial coefficients (descending powers)
p = poly(A);
disp('Characteristic polynomial coefficients:');
disp(p);

% Eigenvalues = roots of the characteristic equation
disp('Eigenvalues of A:');
disp(roots(p));

% Substitute the matrix A into its own polynomial
PA = polyvalm(p, A);
disp('p(A) = A^3 + p(2)*A^2 + p(3)*A + p(4)*I:');
disp(PA);

if norm(PA) < 1e-6
    disp('p(A) is a zero matrix, so the Cayley-Hamilton theorem is verified.');
else
    disp('The theorem is not verified for this matrix.');
end