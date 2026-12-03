clc;
clear;
close all;

% Experiment 1: Matrix operations (addition, subtraction,
% multiplication and transpose)

A = [1 2 3; 4 5 6; 7 8 9];
B = [9 8 7; 6 5 4; 3 2 1];

disp('Matrix A:');
disp(A);

disp('Matrix B:');
disp(B);

C = A + B;
disp('Addition  C = A + B:');
disp(C);

D = A - B;
disp('Subtraction  D = A - B:');
disp(D);

E = A * B;
disp('Multiplication  E = A * B:');
disp(E);

F = A';
disp('Transpose of A:');
disp(F);

G = B';
disp('Transpose of B:');
disp(G);