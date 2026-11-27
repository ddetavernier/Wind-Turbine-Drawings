function parts = floater_tensionleg(p, z_seabed)
%FLOATER_TENSIONLEG  Tension-leg platform: central column, three legs and
%   vertical tendons down to the seabed.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

r     = p.floater_radius;
d     = p.floater_draft;
L     = p.floater_leg_length;
col   = p.floater_color;
pal   = wt_palette();
steel = {'Lighting', 'steel'};

parts = cylinder_parts(r, 0, -d, [0 0], col, 'end', steel{:});

% One rectangular leg (width 2r, height r) along +y, then copied around.
lx = r * [-1 -1 1 1 -1; -1 -1 1 1 -1];
ly = L * [ 1  0 0 1  1;  1  0 0 1  1];
lz = r * [ 0  0 0 0  0;  1  1 1 1  1] - d;

for az = [60 180 300]                       % leg directions [deg]
    R  = rotation_matrix([0 0 1], az - 90);  % +y  ->  azimuth az
    leg = transform_parts([make_part('surf', lx, ly, lz, col, steel{:}), ...
                           make_part('fill', lx(1,:), ly(1,:), lz(1,:), col, steel{:}), ...
                           make_part('fill', lx(2,:), ly(2,:), lz(2,:), col, steel{:})], R);
    tendon = make_part('line', 0.9*L*cosd(az) * [1 1], 0.9*L*sind(az) * [1 1], ...
                       [z_seabed, -d], pal.line, 'Tag', 'mooring');
    parts = [parts, leg, tendon]; %#ok<AGROW>
end
end
