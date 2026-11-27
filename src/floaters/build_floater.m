function parts = build_floater(p, z_seabed, time)
%BUILD_FLOATER  Support structure of one turbine, placed in the scene.
%
%   parts = build_floater(p, z_seabed, time)
%
%   p         resolved parameter struct from ADD_TURBINE
%   z_seabed  height of the seabed in the turbine's local frame
%             (mooring lines and monopiles end here)
%   time      animation phase in [0 1) for the platform motion (default 0)
%
%   Each floater_*.m function builds its geometry around the tower base at
%   the origin; here it is rotated by FLOATER_YAW, moved with the platform
%   motion (mooring lines stay anchored) and moved to (x, y, z).

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 3, time = 0; end

switch p.floater
    case 'none',             parts = no_parts();
    case 'monopile',         parts = floater_monopile(p, z_seabed);
    case 'spar',             parts = floater_spar(p, z_seabed);
    case 'semi-submersible', parts = floater_semisubmersible(p, z_seabed);
    case 'tension-leg',      parts = floater_tensionleg(p, z_seabed);
    case 'buoy',             parts = floater_buoy(p, z_seabed);
    case 'ship',             parts = floater_ship(p);
    otherwise
        error('build_floater:unknownType', 'Unknown floater "%s".', p.floater);
end

if ~p.show_mooring
    parts = parts(~strcmp({parts.tag}, 'mooring'));
end
for k = 1:numel(parts)                             % floater transparency
    parts(k).alpha     = parts(k).alpha     * p.floater_alpha;
    parts(k).edgealpha = parts(k).edgealpha * p.floater_alpha;
end

parts = transform_parts(parts, rotation_matrix([0 0 1], p.floater_yaw));
[Rm, tm] = platform_motion(p, time);
parts = apply_motion(parts, Rm, tm);
parts = transform_parts(parts, eye(3), [p.x, p.y, p.z]);
end
