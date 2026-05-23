% Simple Function Approximation Visualization
% Visualizes the piecewise-constant approximation of f(x) = x^2
% using simple functions phi_k(x) for k = 1, 2, 3.
% This illustrates the concept of function approximation used in
% measure theory and optimization theory.

clear; clc; close all;

f = @(x) x.^2;
x_domain = linspace(0, 2, 1000);
y_original = f(x_domain);

figure('Name', 'Simple Function Approximation of f(x) = x^2', ...
       'NumberTitle', 'off', 'Position', [100, 100, 700, 800]);

for k = 1:3
    subplot(3, 1, k);
    hold on;

    plot(x_domain, y_original, 'b-', 'LineWidth', 2);

    y_approx = zeros(size(x_domain));
    num_intervals = k * 2^k;
    step_height = 1 / 2^k;

    for i = 0:(num_intervals - 1)
        lower_bound = i * step_height;
        upper_bound = (i + 1) * step_height;
        indices = find(f(x_domain) >= lower_bound & f(x_domain) < upper_bound);
        y_approx(indices) = lower_bound;
    end
    indices_geq_k = find(f(x_domain) >= k);
    y_approx(indices_geq_k) = k;

    stairs(x_domain, y_approx, 'r--', 'LineWidth', 1.5);

    title(['Approximation: k = ', num2str(k)], 'FontSize', 14);
    xlabel('x');
    ylabel(['\phi_', num2str(k), '(x)']);
    legend({'f(x) = x^2', ['\phi_', num2str(k), '(x)']}, 'Location', 'northwest');
    grid on;
    axis([0 2 0 4.5]);
    hold off;
end
