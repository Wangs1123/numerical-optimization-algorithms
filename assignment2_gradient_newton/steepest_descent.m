% Steepest Descent Method
% Minimizes f(x1,x2) = 0.5*x1^2 + x2^2 using exact line search.
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

f = @(x1, x2) 0.5*x1^2 + x2^2;
df = @(x1, x2) [x1; 2*x2];
alpha = @(x1, x2) (x1^2 + 4*x2^2) / (x1^2 + 8*x2^2);

x = [2; 1];
eps = 1e-5;

while norm(df(x(1), x(2))) >= eps
    fprintf('Current point: x1 = %.6f, x2 = %.6f\n', x(1), x(2));
    x = x - alpha(x(1), x(2)) * df(x(1), x(2));
end

fprintf('Optimal solution: x1 = %.6f, x2 = %.6f\n', x(1), x(2));
