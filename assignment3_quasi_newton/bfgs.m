% BFGS Quasi-Newton Method
% Minimizes f(x1,x2) = 0.5*x1^2 + x2^2 - x1*x2 - 2*x1 using BFGS update.
% The BFGS method maintains a positive-definite approximation to the inverse
% Hessian, achieving superlinear convergence without computing second derivatives.
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

x0 = [1; 1];
B0 = eye(2, 2);  % initial Hessian approximation
f = @(x1, x2) 0.5*x1^2 + x2^2 - x1*x2 - 2*x1;
df = @(x1, x2) [x1 - x2 - 2; 2*x2 - x1];
alpha = @(x1, x2, d1, d2) -((x1 - x2 - 2)*d1 + (2*x2 - x1)*d2) / ...
                          (d1^2 + 2*d2^2 - 2*d1*d2);
eps = 1e-5;

while norm(df(x0(1), x0(2))) > eps
    d = B0 \ (-df(x0(1), x0(2)));
    a = alpha(x0(1), x0(2), d(1), d(2));
    x1 = x0 + a * d;

    fprintf('Current point: x1 = %.6f, x2 = %.6f\n', x0(1), x0(2));

    s = x1 - x0;
    y = df(x1(1), x1(2)) - df(x0(1), x0(2));

    % BFGS update with curvature condition check
    if y' * s > 0
        B0 = B0 - (B0*s)*(s'*B0)/(s'*B0*s) + (y*y')/(y'*s);
    end
    % If curvature condition fails, keep B0 unchanged (skip update)

    x0 = x1;
end

fprintf('Optimal solution: x1 = %.6f, x2 = %.6f\n', x0(1), x0(2));
fprintf('Final gradient norm: %.8f\n', norm(df(x0(1), x0(2))));
