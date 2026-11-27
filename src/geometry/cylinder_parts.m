function parts = cylinder_parts(radius, z_start, z_end, center, color, caps, varargin)
%CYLINDER_PARTS  Vertical cylinder (optionally with end caps) as parts.
%
%   parts = cylinder_parts(radius, z_start, z_end, center, color, caps, ...)
%
%   radius   cylinder radius [m]
%   z_start  z of the first ring (the "start" cap)
%   z_end    z of the second ring (the "end" cap)
%   center   [x y] position of the axis
%   color    RGB face colour
%   caps     which end caps to close: 'none', 'start', 'end' or 'both'
%   ...      extra options passed to MAKE_PART (e.g. 'Lighting','steel')

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

n_theta = 100;
theta   = linspace(0, 2*pi, n_theta);

x = center(1) + radius * repmat(cos(theta), 2, 1);
y = center(2) + radius * repmat(sin(theta), 2, 1);
z = repmat([z_start; z_end], 1, n_theta);

parts = make_part('surf', x, y, z, color, varargin{:});

if any(strcmp(caps, {'start', 'both'}))
    parts(end+1) = make_part('fill', x(1,:), y(1,:), z(1,:), color, varargin{:});
end
if any(strcmp(caps, {'end', 'both'}))
    parts(end+1) = make_part('fill', x(2,:), y(2,:), z(2,:), color, varargin{:});
end
end
