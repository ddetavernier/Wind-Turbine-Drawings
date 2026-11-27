function parts = mooring_lines(azimuths, r_fairlead, z_fairlead, spread, z_seabed)
%MOORING_LINES  Catenary-shaped mooring lines from a floater to the seabed.
%
%   parts = mooring_lines(azimuths, r_fairlead, z_fairlead, spread, z_seabed)
%
%   azimuths    direction of each line in the x-y plane [deg, 0 = +x axis]
%   r_fairlead  horizontal distance of the attachment point from the centre
%   z_fairlead  height of the attachment point on the floater
%   spread      extra horizontal distance from fairlead to anchor
%   z_seabed    height of the seabed (anchor point)

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

pal = wt_palette();
t   = 0:0.1:1;                                   % 0 = anchor, 1 = fairlead
rad = r_fairlead + spread * (1 - t);
z   = z_seabed + (z_fairlead - z_seabed) * (cosh(t) - 1) / (cosh(1) - 1);

parts = no_parts();
for az = azimuths(:).'
    parts(end+1) = make_part('line', rad * cosd(az), rad * sind(az), z, pal.line, ...
                             'Tag', 'mooring'); %#ok<AGROW>
end
end
