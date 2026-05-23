% Wolfe-Powell Line Search
% Implements the strong Wolfe conditions (Armijo + curvature condition).
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

c1 = 0.3;
c2 = 0.9;
f = @(x) 3*x^4 - 16*x^3 + 30*x^2 - 24*x + 8;
df = @(x) 12*x^3 - 48*x^2 + 60*x - 24;

x_current = 1.5;
d = 1;
alpha = 1.0;
rho = 0.5;

while f(x_current + alpha*d) > f(x_current) + c1*alpha*df(x_current)*d ...
      || abs(df(x_current + alpha*d)*d) < c2*abs(df(x_current)*d)
    alpha = rho * alpha;
end

x_current = x_current + alpha * d;
fprintf('Wolfe-Powell step size alpha = %.6f, x_new = %.6f\n', alpha, x_current);
