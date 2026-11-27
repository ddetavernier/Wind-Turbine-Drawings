function parts = wake_parts(p, time)
%WAKE_PARTS  Wake behind a turbine, drawn as fading discs that travel downwind.
%
%   parts = wake_parts(p, time)
%
%   Discs are released every wake_spacing metres, drift downwind and grow
%   (wake_expansion) while they fade out over wake_length metres.
%   During one animation loop, wake_cycles discs are released, so gifs
%   loop seamlessly.
%
%   Parameters (see ADD_TURBINE): wake, wake_radius, wake_start,
%   wake_length, wake_spacing, wake_expansion, wake_alpha, wake_cycles,
%   wake_color. The wake follows the turbine's yaw; it does not follow the
%   platform motion (the air does not move with the floater).
%
%   time   animation phase in [0 1)

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

parts = no_parts();
if ~p.wake, return; end

% Rotor centre, downwind direction and wake shape per turbine type.
switch p.type
    case {'HAWT', 'underwater-turbine'}
        centre = [0, -p.rotor_overhang, p.tower_height];
        radius = p.blade_length;
        height = p.blade_length;                 % circular disc
        if ~isempty(p.wake_radius), radius = p.wake_radius; height = radius; end
    case {'VAWT-H', 'VAWT-helix', 'VAWT-darrieus'}
        centre = [0, 0, p.blade_bottom_height + p.blade_length / 2];
        radius = p.rotor_radius;
        height = p.blade_length / 2;             % ellipse: rotor width x height
        if ~isempty(p.wake_radius)
            height = height * p.wake_radius / radius;
            radius = p.wake_radius;
        end
    otherwise
        warning('wake_parts:noWake', 'No wake is drawn for a "%s".', p.type);
        return
end

R      = rotation_matrix([0 0 1], p.yaw) * rotation_matrix(p.tilt_axis, p.tilt);
centre = (R * centre.').' + [p.x, p.y, p.z];
along  = (rotation_matrix([0 0 1], p.yaw) * [0; 1; 0]).';   % downwind
side   = (rotation_matrix([0 0 1], p.yaw) * [1; 0; 0]).';   % horizontal, in the disc

% Distances of the discs from the rotor at this time.
L  = p.wake_length;
ds = p.wake_spacing;
n  = ceil(L / ds);                               % discs alive at the same time
s  = mod(time * p.wake_cycles * ds + (0:n-1) * ds, n * ds);
s  = s(s < L);

phi = linspace(0, 2*pi, 200);
for d = sort(s, 'descend')                       % far discs first
    grow  = 1 + p.wake_expansion * d / L;
    alpha = p.wake_alpha * (1 - d / L);
    c  = centre + (p.wake_start + d) * along;
    pts = c + grow * (radius * cos(phi).' * side + height * sin(phi).' * [0 0 1]);
    parts(end+1) = make_part('fill', pts(:,1).', pts(:,2).', pts(:,3).', p.wake_color, ...
                             'Edge', p.wake_color, 'Alpha', alpha, 'EdgeAlpha', alpha); %#ok<AGROW>
end
end
