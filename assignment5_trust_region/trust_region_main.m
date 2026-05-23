function trust_region_main()
% Trust Region Method
% Minimizes the Rosenbrock function f(x1,x2) = 10*(x2-x1^2)^2 + (1-x1)^2
% using a trust-region framework with a quadratic model and exact Hessian.
% Reference: Numerical Optimization Algorithms and Theory, 2nd Edition (Li, Tong, Wan)

    f = @(x1, x2) 10*(x2 - x1^2)^2 + (1 - x1)^2;
    df = @(x1, x2) [20*x1 - 20*x2 - 2 + 2*x1; 20*(x2 - x1)];  % verify gradient

    eps = 1e-4;
    B = [22, -20; -20, 20];  % Hessian (constant)

    x = [100; 100];       % initial point
    Delta = 0.5;          % initial trust-region radius
    Delta_bar = 2.0;      % upper bound on radius
    eta = 0.0;            % acceptance threshold

    k = 0;
    max_iter = 100;

    fprintf('Iter\t x1\t\t x2\t\t f(x)\t\t ||g||\t\t r_k\n');

    while k < max_iter
        g = df(x(1), x(2));
        val_f = f(x(1), x(2));

        % Convergence check
        if norm(g) <= eps
            fprintf('\nConverged: x = [%f; %f]\n', x(1), x(2));
            break;
        end

        % Solve trust-region subproblem
        d = solve_subproblem(g, B, Delta);

        % Trial point
        x_new = x + d;

        % Actual reduction
        actual_red = f(x(1), x(2)) - f(x_new(1), x_new(2));

        % Predicted reduction: q(d) = g'*d + 0.5*d'*B*d
        pred_red = -(g'*d + 0.5*d'*B*d);

        if pred_red == 0
            r = 0;
        else
            r = actual_red / pred_red;
        end

        % Trust-region radius update
        if r > 0.75
            Delta_next = min(2*Delta, Delta_bar);
        elseif r < 0.25
            Delta_next = 0.5 * Delta;
        else
            Delta_next = Delta;
        end

        % Accept or reject step
        if r <= eta
            % Reject step: keep x, shrink radius for next iteration
            Delta = Delta_next;
        else
            % Accept step
            x = x_new;
            Delta = Delta_next;
        end

        fprintf('%d\t %.4f\t %.4f\t %.4f\t %.4e\t %.3f\n', ...
                k, x(1), x(2), val_f, norm(g), r);

        k = k + 1;
    end
end
