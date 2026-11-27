function parts = floater_ship(p)
%FLOATER_SHIP  Trimaran "energy ship": three hulls, curved deck panels and
%   four containers.
%
%   floater_length  half-length of the side hulls (centre hull is 1.2x longer)
%   floater_width   distance between the two side hulls
%   floater_height  hull height

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

l     = p.floater_length;
w     = p.floater_width;
h     = p.floater_height;
col   = p.floater_color;
pal   = wt_palette();
steel = {'Lighting', 'steel'};

% --- Hulls: elliptical outlines, slightly narrower at the keel ---------------
t = linspace(0, 2*pi, 100);
hull = @(a, b, y0) struct( ...
    'x', [a*cos(t); 0.9*a*cos(t)], ...
    'y', [b*sin(t); 0.9*b*sin(t)] + y0, ...
    'z', [h + 0*t; 0*t] + 2*h/3);

side1  = hull(l,       l/15,  w/2);
side2  = hull(l,       l/15, -w/2);
centre = hull(1.2 * l, l/7,   0);

% --- Deck panels: arched surfaces spanning centre hull and side hulls --------
% Each column k of a panel runs from a point on the centre hull outline to
% the matching point on a side hull outline; the arch lifts it up.
arch = 2 * h * (cos(linspace(-pi/4, pi/4, 100)) - cos(-pi/4)).';
span = @(a, b) linspace(a, b, 100).';
panel1 = struct('x', [], 'y', [], 'z', []);
panel2 = panel1;
for k = 1:21
    i_c1 = 14 + k;  i_s1 = 86 - k;      % centre hull -> side hull 1
    i_c2 = 87 - k;  i_s2 = 14 + k;      % centre hull -> side hull 2
    panel1.x(:,k) = span(centre.x(1,i_c1), side1.x(1,i_s1));
    panel1.y(:,k) = span(centre.y(1,i_c1), side1.y(1,i_s1));
    panel1.z(:,k) = span(centre.z(1,i_c1), side1.z(1,i_s1)) + arch;
    panel2.x(:,k) = span(centre.x(1,i_c2), side2.x(1,i_s2));
    panel2.y(:,k) = span(centre.y(1,i_c2), side2.y(1,i_s2));
    panel2.z(:,k) = span(centre.z(1,i_c2), side2.z(1,i_s2)) + arch;
end

parts = no_parts();
for H = [side1, side2, centre]
    parts = [parts, make_part('surf', H.x, H.y, H.z, col, steel{:}), ...
                    make_part('fill', H.x(1,:), H.y(1,:), H.z(1,:), col, steel{:})]; %#ok<AGROW>
end
for P = [panel1, panel2]
    parts = [parts, ...
        make_part('surf', P.x, P.y, P.z, pal.panel, steel{:}), ...
        make_part('line', P.x(:,1:3:end),    P.y(:,1:3:end),    P.z(:,1:3:end),    pal.panelgrid, 'LineWidth', 0.5), ...
        make_part('line', P.x(1:20:end,:).', P.y(1:20:end,:).', P.z(1:20:end,:).', pal.panelgrid, 'LineWidth', 0.5)]; %#ok<AGROW>
end

% --- Containers (16 x 8 x 8 m) on the deck ------------------------------------
cx = [-1 1 1 -1 -1; -1 1 1 -1 -1] * 8;
cy = [ 1 1 -1 -1 1;  1 1 -1 -1 1] * 4;
cz = [ 0 0 0 0 0;  1 1 1 1 1] * 8 + panel2.z(1,1);
for pos = [-80 4.5; -80 -4.5; -63 4.5; -63 -4.5].'
    x = cx + pos(1);  y = cy + pos(2);
    parts = [parts, ...
        make_part('surf', x, y, cz, pal.container, 'Edge', 0.3*[1 1 1], steel{:}), ...
        make_part('fill', x(2,:), y(2,:), cz(2,:), pal.container, steel{:})]; %#ok<AGROW>
end
end
