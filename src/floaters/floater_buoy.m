function parts = floater_buoy(p, z_seabed)
%FLOATER_BUOY  Wide floating disc with three mooring lines (used for the kite).

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

r     = p.floater_radius;
h     = p.floater_height;
top   = p.floater_top;
steel = {'Lighting', 'steel'};

parts = [cylinder_parts(r, top, top - h, [0 0], p.floater_color, 'start', steel{:}), ...
         mooring_lines([150 270 30], 0.6 * r, top - 0.87 * h, p.mooring_spread, z_seabed)];
end
