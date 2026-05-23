function [C, Radius] = find_center_radius(p1, p2, p3)
% FIND_CENTER_RADIUS  Computes the circumcenter and circumradius of three points.

    Xc = (p3(1)^2 * (p1(2) - p2(2)) + ...
          (p1(1)^2 + (p1(2) - p2(2))*(p1(2) - p3(2))) * (p2(2) - p3(2)) + ...
          p2(1)^2 * (-p1(2) + p3(2))) / ...
         (2 * (p3(1)*(p1(2) - p2(2)) + p1(1)*(p2(2) - p3(2)) + p2(1)*(-p1(2) + p3(2))));

    Yc = (p2(2) + p3(2))/2 - (p3(1) - p2(1))/(p3(2) - p2(2)) * ...
         (Xc - (p2(1) + p3(1))/2);

    C = [Xc, Yc];
    Radius = distance(C, p1);
end
