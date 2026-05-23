% Minimum Enclosing Circle Demo
% Uses Welzl's randomized algorithm to compute the minimum enclosing circle
% of a set of 2D points.
%
% This is a standalone utility used in Assignment 1.

clear; clc;

n = 10;
p = rand(10, 2) * 10;
m = 1;
b = [-10, -10; -10, -10; -10, -10];

[C, minRad] = mincircle(n, p, m, b);
fprintf('Center: (%.4f, %.4f)\n', C(1), C(2));
fprintf('Radius: %.4f\n', minRad);
