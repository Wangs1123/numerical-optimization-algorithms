% Golden Section Search (0.618 Method)
% An exact line search method for unimodal functions on a bounded interval.
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

lambda = (sqrt(5) - 1) / 2;  % golden ratio conjugate
eps = 1e-4;
f = @(x) 3*x^4 - 16*x^3 + 30*x^2 - 24*x + 8;
a = 0; b = 3;

while b - a > eps
    v = a + (b - a) * lambda;
    u = b - (b - a) * lambda;
    if f(u) == f(v)
        a = u; b = v;
    elseif f(u) < f(v)
        b = v;
    else
        a = u;
    end
end

x_opt = (a + b) / 2;
fprintf('Optimal solution: x = %.6f, f(x) = %.6f\n', x_opt, f(x_opt));
