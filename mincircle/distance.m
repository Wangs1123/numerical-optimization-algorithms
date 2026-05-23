function dist = distance(x, y)
% DISTANCE  Euclidean distance between two points.
    dist = sqrt(sum((x - y).^2));
end
