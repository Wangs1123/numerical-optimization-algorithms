% Newton's Method
% Minimizes f(x1,x2) = 0.5*x1^2 + x2^2 - x1*x2 - x1 using Newton direction.
% Demonstrates quadratic convergence to [2; 1].
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

x0 = [1; 1];
f = @(x1, x2) 0.5*x1^2 + x2^2 - x1*x2 - x1;
df = @(x1, x2) [x1 - x2 - 1; -x1 + 2*x2];
d2f = [1, -1; -1, 2];  % constant Hessian
d = @(x1, x2) -[x1 - 2; x2 - 1];
alpha = @(x1, x2, d1, d2) -((x1 - x2 - 1)*d1 + (-x1 + 2*x2)*d2) / ...
                          (d1^2 + 2*d2^2 - 2*d1*d2);
eps = 1e-5;

while norm(df(x0(1), x0(2))) > eps
    fprintf('Current point: x1 = %.6f, x2 = %.6f\n', x0(1), x0(2));
    dk = d(x0(1), x0(2));
    x0 = x0 + alpha(x0(1), x0(2), dk(1), dk(2)) * dk;
end

fprintf('Optimal solution: x1 = %.6f, x2 = %.6f\n', x0(1), x0(2));
fprintf('Note: converges to [2;1], exhibiting quadratic termination.\n');
