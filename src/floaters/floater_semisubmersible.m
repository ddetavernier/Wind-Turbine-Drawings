function parts = floater_semisubmersible(p, z_seabed)
%FLOATER_SEMISUBMERSIBLE  Column-stabilised floater with braces and mooring lines.
%
%   floater_n_columns columns are placed on a circle of radius
%   floater_column_distance around the tower. Each column has a heave plate
%   at its foot. Braces connect neighbouring columns (top, bottom and
%   diagonal) and the tower to each column. One mooring line per column.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

n     = p.floater_n_columns;
r     = p.floater_radius;
h     = p.floater_height;
dist  = p.floater_column_distance;
rb    = p.floater_brace_radius;
col   = p.floater_color;
steel = {'Lighting', 'steel'};

% Column centres, the first one at -y.
az     = -90 - (0:n-1) * 360 / n;                     % azimuth of each column [deg]
centre = dist * [cosd(az(:)), sind(az(:))];

z_top = 0.8 * h;                                      % height of the upper braces
z_low = 0.2 * h;                                      % height of the lower braces

parts = no_parts();
for i = 1:n
    j  = mod(i, n) + 1;                               % neighbouring column
    ci = centre(i,:);
    cj = centre(j,:);

    parts = [parts, ...
        cylinder_parts(r,       0,      h,      ci, col, 'both', steel{:}), ...   % column
        cylinder_parts(1.5 * r, -0.16*h, 0.04*h, ci, col, 'both', steel{:}), ...  % heave plate
        tube_part([ci z_top], [cj z_top], rb, col, steel{:}), ...   % upper ring brace
        tube_part([0 0 z_top], [ci z_top], rb, col, steel{:}), ...  % tower-to-column brace
        tube_part([ci z_top], [cj z_low], rb, col, steel{:}), ...   % diagonal brace
        tube_part([ci z_low], [cj z_low], rb, col, steel{:})];      %#ok<AGROW> lower ring brace
end

parts = [parts, mooring_lines(az, dist, 0, p.mooring_spread, z_seabed)];
end
