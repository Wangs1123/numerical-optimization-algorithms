function q = solve_model(x1, x2, d)
% SOLVE_MODEL  Evaluates the quadratic model at a given point.
%   q(d) = f(x) + g(x)'*d + 0.5*d'*B*d

    f = @(x1, x2) 10*(x2 - x1^2)^2 + (1 - x1)^2;
    df = @(x1, x2) [20*x1 - 20*x2 - 2 + 2*x1; 20*(x2 - x1)];
    B = [22, -20; -20, 20];

    q = f(x1, x2) + df(x1, x2)'*d + 0.5*d'*B*d;
end
