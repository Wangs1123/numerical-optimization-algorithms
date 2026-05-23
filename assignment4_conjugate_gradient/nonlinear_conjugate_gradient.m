% Nonlinear Conjugate Gradient Methods
% Minimizes f(x1,x2) = 0.5*x1^2 + x2^2 - x1*x2 - x1 using various CG formulas.
% Supported beta formulas: HS, FR, PRP, CD, DY
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

clear; clc;

f = @(x1, x2) 0.5*x1^2 + x2^2 - x1*x2 - x1;
df = @(x1, x2) [x1 - x2 - 1; 2*x2 - x1];
x0 = [0; 1];

fprintf('Initial point: x1 = %.4f, x2 = %.4f\n', x0(1), x0(2));

% Exact line search step size for this quadratic function
alpha = @(x1, x2, d1, d2) (d1 + d1*x2 + d2*x1 - d1*x1 - 2*d2*x2) / ...
                           (d1^2 + 2*d2^2 - 2*d1*d2);

g0 = df(x0(1), x0(2));
d0 = -g0;  % initial search direction = negative gradient
k = 0;
eps = 1e-8;

while k < 100
    x = x0 + alpha(x0(1), x0(2), d0(1), d0(2)) * d0;
    g1 = df(x(1), x(2));

    % beta formulas (uncomment the desired one):
    % beta = (g1'*(g1-g0)) / (d0'*(g1-g0));  % HS (Hestenes-Stiefel)
    % beta = (g1'*g1) / (g0'*g0);            % FR (Fletcher-Reeves)
    % beta = (g1'*(g1-g0)) / (g0'*g0);       % PRP (Polak-Ribiere-Polyak)
    % beta = -(g1'*g1) / (d0'*g0);           % CD (Conjugate Descent)
    beta = (g1'*g1) / (d0'*(g1-g0));          % DY (Dai-Yuan)

    d0 = -g1 + beta * d0;

    x0 = x;
    g0 = g1;
    k = k + 1;

    fprintf('Current point: x1 = %.4f, x2 = %.4f\n', x0(1), x0(2));

    if norm(df(x0(1), x0(2))) < eps
        break;
    end
end

fprintf('\nFinal converged point: x1 = %.4f, x2 = %.4f\n', x0(1), x0(2));
