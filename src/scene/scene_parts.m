function parts = scene_parts(scene, time, with_turbulence)
%SCENE_PARTS  All geometry of a scene except the landscape.
%
%   parts = scene_parts(scene, time)
%   parts = scene_parts(scene, time, false)    without the turbulence cloud
%
%   Turbines, floaters (one per site), wakes and inflow at the animation
%   phase TIME in [0 1). Each turbine looks up the landscape under its
%   tower base (LANDSCAPE_AT): at sea the seabed sets where mooring lines
%   and monopiles end; on land the tower starts at the ground. The
%   landscape itself is drawn by DRAW_LANDSCAPE.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 2, time = 0; end
if nargin < 3, with_turbulence = true; end

parts = no_parts();
drawn_floaters = {};
for k = 1:numel(scene.turbines)
    p = scene.turbines{k};
    L = landscape_at(scene, p.x, p.y);           % what lies under the tower base

    % On land the tower starts at the ground (in the turbine frame).
    z_ground = 0;
    if strcmp(L.kind, 'land'), z_ground = L.ground_z - p.z; end
    parts = [parts, build_turbine(p, time, z_ground)]; %#ok<AGROW>

    % Each floater once per site, so several turbines can share one.
    % (Different motion or transparency = a different floater, e.g. ghosts.)
    key = sprintf('%g|%g|%g|%s|%s', p.x, p.y, p.z, p.floater, mat2str([ ...
          p.motion_surge(:); p.motion_sway(:); p.motion_heave(:); p.motion_pitch(:); ...
          p.motion_roll(:); p.motion_yaw(:); p.floater_alpha; p.floater_yaw].'));
    if ~any(strcmp(drawn_floaters, key))
        drawn_floaters{end+1} = key; %#ok<AGROW>
        z_seabed = L.ground_z - p.z;             % seabed in the turbine frame
        parts = [parts, build_floater(p, z_seabed, time)]; %#ok<AGROW>
    end

    parts = [parts, wake_parts(p, time)]; %#ok<AGROW>
end

parts = [parts, inflow_parts(scene, time, with_turbulence)];
end
