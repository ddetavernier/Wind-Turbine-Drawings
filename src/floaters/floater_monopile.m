function parts = floater_monopile(p, z_seabed)
%FLOATER_MONOPILE  Bottom-fixed monopile: yellow section + grey pile to the seabed.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

r   = p.floater_radius;
d   = p.floater_draft;
pal = wt_palette();
steel = {'Lighting', 'steel'};

parts = [cylinder_parts(r,        0,     -d,       [0 0], p.floater_color, 'none',  steel{:}), ...
         cylinder_parts(1.01 * r, -0.1*d, z_seabed, [0 0], pal.pile,       'start', steel{:})];
end
