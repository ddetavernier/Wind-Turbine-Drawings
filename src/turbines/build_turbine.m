function parts = build_turbine(p, time, z_ground)
%BUILD_TURBINE  Complete turbine (tower + rotor) placed in the scene.
%
%   parts = build_turbine(p, time)
%   parts = build_turbine(p, time, z_ground)
%
%   p         resolved parameter struct from ADD_TURBINE
%   time      animation phase in [0 1): the rotor turns one revolution per
%             loop and the platform motion follows PLATFORM_MOTION (default 0)
%   z_ground  height (in the turbine frame) where the tower starts; used on
%             land blocks so the hidden tower foot cannot stick out below
%             a thin ground block (default 0 = tower base)
%
%   Steps: build the type-specific parts in the local frame, add the tower,
%   tilt and yaw the whole turbine about its base, apply the platform
%   motion, move it to (x, y, z).

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 2, time = 0; end
if nargin < 3, z_ground = 0; end
angle = p.rotor_angle - 360 * time;

switch p.type
    case {'HAWT', 'underwater-turbine'}
        rotor = build_hawt(p, angle);
    case {'VAWT-H', 'VAWT-helix', 'VAWT-darrieus'}
        rotor = build_vawt(p, angle);
    case 'kite'
        rotor = build_kite(p);
    otherwise
        error('build_turbine:unknownType', 'Unknown turbine type "%s".', p.type);
end

parts = [tower_parts(p, z_ground), rotor];

R = rotation_matrix([0 0 1], p.yaw) * rotation_matrix(p.tilt_axis, p.tilt);
parts = transform_parts(parts, R);

[Rm, tm] = platform_motion(p, time);
parts = apply_motion(parts, Rm, tm);
parts = transform_parts(parts, eye(3), [p.x, p.y, p.z]);
end


function parts = tower_parts(p, z0)
% Cylindrical tower from z = z0 (normally 0) to z = tower_height. When the
% support structure has a transition piece, the lower 2/9 of the tower is
% drawn in the floater colour.
r = p.tower_radius;
h = p.tower_height;
white = {'Alpha', p.alpha};

if p.transition_piece
    z_split = 2 * h / 9;
    parts = [cylinder_parts(r, z0, z_split, [0 0], p.floater_color, 'none', ...
                            'Lighting', 'steel', 'Alpha', p.floater_alpha * p.alpha), ...
             cylinder_parts(r, z_split, h, [0 0], p.turbine_color, 'none', white{:})];
else
    parts = cylinder_parts(r, z0, h, [0 0], p.turbine_color, 'none', white{:});
end

if p.tower_top_cap
    parts = [parts, cylinder_cap(r, h, p.turbine_color, white)];
end
end


function part = cylinder_cap(r, z, color, opts)
theta = linspace(0, 2*pi, 100);
part  = make_part('fill', r*cos(theta), r*sin(theta), z + 0*theta, color, opts{:});
end
