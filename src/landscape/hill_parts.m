function parts = hill_parts(q)
%HILL_PARTS  Geometry of an onshore or hills landscape piece.
%
%   parts = hill_parts(q)
%
%   q   landscape piece from ADD_LANDSCAPE ('onshore' or 'hills')
%
%   A block of q.size centred on (q.x, q.y): the grass surface from
%   HILL_SURFACE, with below it layer_thickness = [grass sand soil]. The
%   sand is measured below the grass at the lowest point of the hills.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

nature = {'Lighting', 'nature'};
[x, y, z] = hill_surface(q);

t_grass = q.layer_thickness(1);
z_sand  = min(z(:)) - t_grass - q.layer_thickness(2);     % flat sand bottom
z_soil  = z_sand - q.layer_thickness(3);

% --- Grass surface and side walls ----------------------------------------------
edges = {{1, ':'}, {':', 1}, {size(x,1), ':'}, {':', size(x,2)}};
parts = make_part('surf', x, y, z, q.grass_color, nature{:});
for e = edges
    i = e{1}{1};  j = e{1}{2};
    ex = x(i,j);  ey = y(i,j);  ez = z(i,j);
    ex = ex(:).'; ey = ey(:).'; ez = ez(:).';
    parts = [parts, ...
        make_part('fill', [ex, flip(ex)], [ey, flip(ey)], [ez - t_grass, flip(ez)], q.grass_color, nature{:}), ...
        make_part('fill', [ex, flip(ex)], [ey, flip(ey)], [ez - t_grass, z_sand + 0*ez], q.sand_color, nature{:})]; %#ok<AGROW>
end
parts = [parts, make_part('surf', x, y, z_sand + 0*z, q.sand_color, nature{:})];

% --- Soil box -----------------------------------------------------------------
W = q.size(1);  L = q.size(2);
bx = q.x + W/2 * [-1 1 1 -1 -1];
by = q.y + L/2 * [-1 -1 1 1 -1];
parts = [parts, ...
    make_part('surf', [bx; bx], [by; by], [z_soil + 0*bx; z_sand + 0*bx], q.soil_color, nature{:}), ...
    make_part('fill', bx, by, z_soil + 0*bx, q.soil_color, nature{:}), ...
    make_part('fill', bx, by, z_sand + 0*bx, q.soil_color, nature{:})];
end
