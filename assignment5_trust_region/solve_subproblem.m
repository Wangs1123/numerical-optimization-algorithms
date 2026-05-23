function d = solve_subproblem(g, B, Delta)
% SOLVE_SUBPROBLEM  Solves the trust-region subproblem using the dogleg method.
%   min  m(d) = g'*d + 0.5*d'*B*d   s.t.  ||d|| <= Delta
%
% Inputs:
%   g     - gradient vector (column)
%   B     - Hessian matrix (must be positive definite)
%   Delta - current trust-region radius
%
% Output:
%   d     - computed step vector

    % Full Newton step (unconstrained minimizer)
    pB = -B \ g;
    if norm(pB) <= Delta
        d = pB;  % Newton step lies within trust region
        return;
    end

    % Cauchy point (steepest descent direction scaled)
    g_sq = g' * g;
    curvature = g' * B * g;
    alpha = g_sq / curvature;
    pU = -alpha * g;

    % If Cauchy point is outside trust region, take step along -g
    if norm(pU) >= Delta
        d = -(Delta / norm(g)) * g;
        return;
    end

    % Dogleg: interpolate between Cauchy point and Newton step
    p_diff = pB - pU;
    a = p_diff' * p_diff;
    b = 2 * (pU' * p_diff);
    c_coeff = pU' * pU - Delta^2;
    delta_sqrt = sqrt(b^2 - 4*a*c_coeff);
    tau = (-b + delta_sqrt) / (2*a);

    d = pU + tau * p_diff;
end
