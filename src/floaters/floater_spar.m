function parts = floater_spar(p, z_seabed)
%FLOATER_SPAR  Spar buoy: slender column with a wider ballast section, 3 mooring lines.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

r     = p.floater_radius;
d     = p.floater_draft;
steel = {'Lighting', 'steel'};

parts = [cylinder_parts(r, 0, -d, [0 0], p.floater_color, 'none', steel{:}), ...
         cylinder_parts(p.floater_ballast_radius, -0.1*d, -1.1*d, [0 0], ...
                        p.floater_color, 'start', steel{:}), ...
         mooring_lines([150 270 30], r, -0.8*d, p.mooring_spread, z_seabed)];
end
