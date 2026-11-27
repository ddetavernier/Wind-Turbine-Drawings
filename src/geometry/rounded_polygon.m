function xy_out = rounded_polygon(xy, radius, n_arc)
%ROUNDED_POLYGON  Closed polygon with circular arcs at its corners.
%
%   xy_out = rounded_polygon(xy, radius)
%   xy_out = rounded_polygon(xy, radius, n_arc)
%
%   xy      N x 2 corner points [x y] of a closed polygon (the last point
%           connects back to the first; do not repeat the first point)
%   radius  corner radius: a scalar for all corners, or N values (one per
%           corner, 0 = sharp corner)
%   n_arc   number of points per corner arc (default 10)
%
%   xy_out  (N*n_arc) x 2 points of the rounded outline, starting at the
%           arc of the first corner. Each arc is tangent to both edges that
%           meet at the corner. A warning is given when a radius is too
%           large for the edges around it.
%
%   Works on its own, e.g.
%       sq = [0 0; 1 0; 1 1; 0 1];
%       r  = rounded_polygon(sq, 0.2);
%       fill(r(:,1), r(:,2), 'g'); axis equal

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 3, n_arc = 10; end
if size(xy, 2) ~= 2
    error('rounded_polygon:shape', 'xy must be an N x 2 matrix of corner points.');
end

n = size(xy, 1);
radius = radius(:) .* ones(n, 1);                % one radius per corner
xy_out = zeros(n * n_arc, 2);

for k = 1:n
    P = xy(k, :);
    A = xy(mod(k - 2, n) + 1, :);                % previous corner
    B = xy(mod(k, n) + 1, :);                    % next corner
    rows = (k - 1) * n_arc + (1:n_arc);

    % Unit vectors from the corner along both edges.
    u1 = (A - P) / norm(A - P);
    u2 = (B - P) / norm(B - P);
    half = acos(max(-1, min(1, dot(u1, u2)))) / 2;   % half the corner angle

    % Sharp corner, or (almost) no corner at all: keep the point itself.
    if radius(k) <= 0 || half > pi/2 - 1e-9
        xy_out(rows, :) = repmat(P, n_arc, 1);
        continue
    end

    % Tangent points on both edges and the centre of the arc.
    t = radius(k) / tan(half);                   % distance corner -> tangent point
    if t > min(norm(A - P), norm(B - P)) / 2
        warning('rounded_polygon:radius', ...
                'Radius %g at corner %d is too large for its edges.', radius(k), k);
    end
    T1 = P + t * u1;
    T2 = P + t * u2;
    bisector = (u1 + u2) / norm(u1 + u2);
    C  = P + radius(k) / sin(half) * bisector;

    % Arc from T1 to T2 around C, along the short way.
    a1 = atan2(T1(2) - C(2), T1(1) - C(1));
    a2 = atan2(T2(2) - C(2), T2(1) - C(1));
    sweep = mod(a2 - a1 + pi, 2*pi) - pi;
    a = a1 + linspace(0, 1, n_arc).' * sweep;
    xy_out(rows, :) = C + radius(k) * [cos(a), sin(a)];
end
end
