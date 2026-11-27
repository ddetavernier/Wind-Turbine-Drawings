function parts = build_kite(p)
%BUILD_KITE  Kite wing, tether and bridle lines (local frame).
%
%   parts = build_kite(p)
%
%   The tether starts at the top of the mast (the "tower", added by
%   BUILD_TURBINE) and ends in a bridle point just below the wing, from
%   where four bridle lines go to the corners of the wing.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

s     = p.wing_size;
white = {'Alpha', p.alpha};

% --- Wing: a parabolic arch, swept through a range of pitch angles -----------
u      = -1:0.01:1;                          % spanwise coordinate
arch_x = 1.2 * s * u;
arch_z = s * (1 - u.^2) + 0.5 * s;
pitch  = (deg2rad(5):-0.01:deg2rad(-35)).';  % chordwise "rows" of the wing

wx = repmat(arch_x, numel(pitch), 1);
wy = -sin(pitch) * arch_z + p.wing_offset;
wz =  cos(pitch) * arch_z + p.wing_altitude;

% --- Tether: sagging line from the mast top to the bridle point --------------
bridle = [0, s, p.wing_altitude - s/4];
t  = 0:0.1:1;
tx = zeros(size(t));
ty = bridle(2) * t;
tz = p.tower_height + (bridle(3) - p.tower_height) * (cosh(t) - 1) / (cosh(1) - 1);

% --- Bridle lines from the four wing corners to the bridle point --------------
corners = [1 1; size(wx,1) 1; 1 size(wx,2); size(wx,1) size(wx,2)];
pal     = wt_palette();

parts = [make_part('surf', wx, wy, wz, p.turbine_color, white{:}), ...
         make_part('line', tx, ty, tz, pal.line)];
for k = 1:4
    i = corners(k,1);  j = corners(k,2);
    parts(end+1) = make_part('line', [wx(i,j) bridle(1)], [wy(i,j) bridle(2)], ...
                             [wz(i,j) bridle(3)], pal.line); %#ok<AGROW>
end
end
