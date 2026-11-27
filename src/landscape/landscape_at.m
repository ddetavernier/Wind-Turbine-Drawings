function L = landscape_at(scene, x, y)
%LANDSCAPE_AT  What lies under the point (x, y): sea, land or nothing.
%
%   L = landscape_at(scene, x, y)
%
%   L.kind         'sea', 'land' or 'none'
%   L.ground_z     z of the seabed / ground surface
%   L.water_depth  depth of the sea (0 on land)
%   L.sea_level    z of the sea surface
%
%   Onshore and hills pieces are checked first (in the order they were
%   added), then the row of offshore and shore pieces. Where there is no
%   landscape, a sea of 128 m depth is assumed, so that floaters still get
%   mooring lines of a sensible length.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

default_depth = 128;

% --- Onshore / hills blocks -----------------------------------------------------
for k = 1:numel(scene.landscapes)
    q = scene.landscapes{k};
    if ~any(strcmp(q.type, {'onshore', 'hills'})), continue; end
    if abs(x - q.x) <= q.size(1)/2 && abs(y - q.y) <= q.size(2)/2
        [gx, gy, gz] = hill_surface(q);
        F = griddedInterpolant(gx, gy, gz);
        L = struct('kind', 'land', 'ground_z', F(x, y), 'water_depth', 0, ...
                   'sea_level', q.ground_height);
        return
    end
end

% --- Row of offshore / shore pieces ---------------------------------------------
row = row_profile(scene, true);
sea_level = 20;
if ~isempty(row)
    sea_level = row.sea_level;
    if x >= row.x(1) && x <= row.x(end)
        lo = interp1(row.x, row.y_lo, x);
        hi = interp1(row.x, row.y_hi, x);
        if y >= lo && y <= hi
            depth = interp1(row.x, row.depth, x);
            kind  = 'sea';
            if depth <= 0, kind = 'land'; end
            L = struct('kind', kind, 'ground_z', sea_level - depth, ...
                       'water_depth', depth, 'sea_level', sea_level);
            return
        end
    end
end

% --- Nothing here ------------------------------------------------------------
L = struct('kind', 'none', 'ground_z', sea_level - default_depth, ...
           'water_depth', default_depth, 'sea_level', sea_level);
end
