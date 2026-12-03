clc;
clear;
close all;

% Experiment 2: Rank and inverse of a matrix

A = [1 2 3; 0 1 4; 2 3 1];

disp('Matrix A:');
disp(A);

r = rank(A);
d = det(A);
fprintf('Rank of A = %d\n', r);
fprintf('Determinant of A = %d\n', d);

% The inverse exists only when the matrix is non-singular
if r == size(A, 1)
    invA = inv(A);
    disp('Inverse of A (A^-1):');
    disp(invA);

    % Verification: A * A^-1 should give the identity matrix
    disp('Verification  A * A^-1:');
    disp(A * invA);
else
    disp('A is singular, so the inverse does not exist.');
end