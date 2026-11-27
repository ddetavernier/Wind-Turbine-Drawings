function [x, y, z] = hill_surface(q)
%HILL_SURFACE  Grass height field of an onshore or hills piece.
%
%   [x, y, z] = hill_surface(q)
%
%   q        landscape piece from ADD_LANDSCAPE ('onshore' or 'hills')
%   x, y     100 x 100 grid (ndgrid) in absolute coordinates
%   z        height of the grass surface
%
%   The surface is a sum of cosine bumps (wavelength hill_wavelength),
%   scaled to hill_height from the lowest to the highest point, and shifted
%   so that the ground at ground_point is at ground_height. hill_seed = 0
%   gives the shape of the original drawing; other integers give random
%   bumps. hill_height = 0 gives flat land.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

W = q.size(1);  L = q.size(2);  L2 = q.hill_wavelength;

[x, y] = ndgrid(linspace(-W/2, W/2, 100), linspace(-L/2, L/2, 100));
z = 2 * cos(x * pi/L2) .* cos(y * pi/L2);
if q.hill_seed == 0
    bump_i = [9 4 9 6 10];                     % shape of the original drawing
    bump_j = [18 21 24 3 15];
    bump_a = [-1.4301 1.5411 0.6080 -5.6432 -0.5867];
else
    rng_state = rng(q.hill_seed);
    bump_i = randi(size(x,1), 1, 5);
    bump_j = randi(size(y,2), 1, 5);
    bump_a = randn(1, 5);
    rng(rng_state);
end
for n = 1:numel(bump_a)
    xi = x(bump_i(n), bump_j(n));
    yi = y(bump_i(n), bump_j(n));
    z  = z + 2 * bump_a(n) * cos((x - xi) * pi/L2) .* cos((y - yi) * pi/L2);
end

% Scale to hill_height, then put the ground at ground_point on ground_height
% (the lowest grass point within ~10 m of ground_point).
z = z - min(z(:));
z = z * q.hill_height / max(max(z(:)), eps);             % hill_height 0 = flat
gx = q.ground_point(1) - q.x;  gy = q.ground_point(2) - q.y;
base = z(hypot(x - gx, y - gy) <= 10 + max(W, L) / 99);
if isempty(base), base = 0; end
z = z - min(base) + q.ground_height;

x = x + q.x;
y = y + q.y;
end
