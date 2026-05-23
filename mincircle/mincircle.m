function [C, minRad] = mincircle(n, p, m, b)
% MINCIRCLE  Recursively computes the minimum enclosing circle of a point set.
% Uses Welzl's randomized algorithm.
%
% Inputs:
%   n - number of points
%   p - n-by-2 matrix of points
%   m - number of boundary points (1, 2, or 3)
%   b - 3-by-2 matrix of boundary points
%
% Outputs:
%   C     - center of minimum enclosing circle
%   minRad - radius of minimum enclosing circle

    c = [-1, -1];
    r = 0;

    if m == 2
        c = b(1, :);
        r = 0;
    elseif m == 3
        c = (b(1, :) + b(2, :)) / 2;
        r = distance(b(1, :), c);
    elseif m == 4
        [C, minRad] = find_center_radius(b(1, :), b(2, :), b(3, :));
        return;
    end

    C = c;
    minRad = r;

    for i = 1:n
        if distance(p(i, :), C) > minRad
            if all(b(1, :) ~= p(i, :)) && ...
               all(b(2, :) ~= p(i, :)) && ...
               all(b(3, :) ~= p(i, :))
                b(m, :) = p(i, :);
                [C, minRad] = mincircle(i, p, m+1, b);
            end
        end
    end
end
