function parts = arrow_parts(p1, p2, color, stem_radius, tip_radius)
%ARROW_PARTS  3-D arrow (cylindrical stem + cone tip) from p1 to p2.
%
%   parts = arrow_parts(p1, p2, color, stem_radius, tip_radius)
%
%   The cone has an opening angle of 22.5 degrees. Arrows shorter than the
%   cone are drawn as a cone only.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

p1 = p1(:).';  p2 = p2(:).';
d  = p2 - p1;
L  = norm(d);
parts = no_parts();
if L < eps, return; end

tip_length = tip_radius / tand(22.5 / 2);
if L <= tip_length                         % only a cone
    tip_length = L;
    tip_radius = L * tand(22.5 / 2);
end
u  = d / L;
p3 = p2 - tip_length * u;                  % start of the cone

if L > tip_length
    parts = tube_part(p1, p3, stem_radius, color);
end

% Cone along +z, then rotated onto the arrow direction.
theta = linspace(0, 2*pi, 50);
cx = [tip_radius * cos(theta); 0 * theta];
cy = [tip_radius * sin(theta); 0 * theta];
cz = [0 * theta; tip_length + 0 * theta];
cone = [make_part('surf', cx, cy, cz, color), ...
        make_part('fill', cx(1,:), cy(1,:), cz(1,:), color)];

axis = cross([0 0 1], u);
if norm(axis) < 1e-12
    R = diag([1, 1, sign(u(3))]);
else
    R = rotation_matrix(axis, acosd(max(-1, min(1, u(3)))));
end
parts = [parts, transform_parts(cone, R, p3)];
end
