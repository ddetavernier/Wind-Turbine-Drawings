function lim = scene_bounds(scene, times)
%SCENE_BOUNDS  Bounding box of a scene over several animation times.
%
%   lim = scene_bounds(scene, times)
%
%   lim    [xmin xmax ymin ymax zmin zmax]
%   times  animation phases in [0 1) to include (default 0)
%
%   Used by MAKE_GIF to keep the axis limits identical in every frame, so
%   the picture does not shift or zoom while things move.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 2, times = 0; end
lim = [inf -inf inf -inf inf -inf];

% Everything that moves (turbulence is covered by its box below).
for t = times(:).'
    for q = scene_parts(scene, t, false)
        lim = grow(lim, q.x(:), q.y(:), q.z(:));
    end
end

% Landscape pieces: sea / shore blocks including the wave crests, and the
% onshore / hills blocks.
for k = 1:numel(scene.landscapes)
    q = scene.landscapes{k};
    if any(strcmp(q.type, {'offshore', 'shore'}))
        h = q.size / 2;
        crest = 0;
        if isfield(q, 'wave_height'), crest = q.wave_height; end   % shore: no waves
        lim = grow(lim, q.x + [-h(1); h(1)], q.y + [-h(2); h(2)], ...
                   [q.ground_bottom - q.soil_thickness; q.sea_level + crest]);
    else
        for part = hill_parts(q)
            lim = grow(lim, part.x(:), part.y(:), part.z(:));
        end
    end
end

% Turbulence region of the inflow.
in = scene.inflow;
if ~isempty(in) && in.turbulence
    [bx, by, bz] = ndgrid(in.width/2 * [-1 1], ...
                          in.turbulence_start + [0 in.turbulence_length], ...
                          in.turbulence_z);
    P = [bx(:), by(:), bz(:)] * rotation_matrix([0 0 1], in.direction - 90).' ...
        + [in.position(1), in.position(2), 0];
    lim = grow(lim, P(:,1), P(:,2), P(:,3));
end
end


function lim = grow(lim, x, y, z)
lim = [min(lim(1), min(x)), max(lim(2), max(x)), ...
       min(lim(3), min(y)), max(lim(4), max(y)), ...
       min(lim(5), min(z)), max(lim(6), max(z))];
end
