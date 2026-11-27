function parts = build_hawt(p, rotor_angle)
%BUILD_HAWT  Blades and nacelle of a horizontal-axis turbine (local frame).
%
%   parts = build_hawt(p, rotor_angle)
%
%   p            parameter struct (see TURBINE_DEFAULTS 'HAWT')
%   rotor_angle  azimuth of blade 1 [deg]
%
%   Local frame: tower axis = z axis, tower base at the origin, hub at
%   z = tower_height. The rotor turns in the x-z plane and sits at
%   y = -rotor_overhang (i.e. the turbine faces the -y direction).
%   The tower itself is added by BUILD_TURBINE.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

n_span   = 30;      % blade sections from root to tip
n_tip    = 8;       % number of outer sections painted in the tip colour
hub_z    = p.tower_height;
L        = p.blade_length;
white    = {'Alpha', p.alpha};

% --- Blade in its reference position (pointing up, along +z) -----------------
af = load_airfoil(p.airfoil);
af = [af; af(1,:)];                                    % close the contour

[r_n, c_n] = hawt_chord_distribution();
zeta  = linspace(0, L, n_span).';                       % span positions
chord = interp1(r_n * L, c_n * p.blade_chord_scale, zeta) * L;

bx = chord .* af(:,1).' - 0.5 * p.tower_radius;                       % chordwise
by = chord .* af(:,2).' * p.blade_thickness_scale - p.rotor_overhang; % thickness
bz = repmat(zeta, 1, size(af, 1));                                     % spanwise

% --- Copy the blade around the hub --------------------------------------------
% Flapwise deflection bends the blade along y (downwind) quadratically.
bend = (zeta / L).^2;                                   % 0 at the root, 1 at the tip
deflection = p.blade_deflection(:).' .* ones(1, p.n_blades);

parts = no_parts();
for i = 1:p.n_blades
    parts = [parts, one_blade(i, deflection(i), p.alpha)]; %#ok<AGROW>
end
for g = 1:size(p.blade_ghosts, 1)                       % transparent extra blades
    parts = [parts, one_blade(p.blade_ghosts(g,1), p.blade_ghosts(g,2), ...
                              p.ghost_alpha * p.alpha)]; %#ok<AGROW>
end

% --- Swept area: translucent disc in the rotor plane --------------------------
if p.show_swept_area
    phi = linspace(0, 2*pi, 100);
    pal = wt_palette();
    parts(end+1) = make_part('fill', L * cos(phi), -p.rotor_overhang + 0*phi, ...
                             hub_z + L * sin(phi), pal.swept, 'Alpha', p.swept_area_alpha);
end

% --- Nacelle: a box behind the rotor plus an ellipsoidal spinner --------------
w = p.nacelle_width;  l = p.nacelle_length;  h = p.nacelle_height;

nx = w/2 * [-1 -1 1 1 -1; -1 -1 1 1 -1];
ny = l   * [ 1  0 0 1  1;  1  0 0 1  1] - l/4;
nz = h   * [ 0  0 0 0  0;  1  1 1 1  1] + hub_z - h/2;

[sx, sy, sz] = ellipsoid(0, 0, 0, w/2, p.nose_length, h/2, 90);
sy = sy + p.nose_offset;
sz = sz + hub_z;

parts = [parts, ...
    make_part('surf', nx, ny, nz, p.turbine_color, white{:}), ...
    make_part('fill', nx(1,:), ny(1,:), nz(1,:), p.turbine_color, white{:}), ...
    make_part('fill', nx(2,:), ny(2,:), nz(2,:), p.turbine_color, white{:}), ...
    make_part('surf', sx, sy, sz, p.turbine_color, white{:})];


    function bp = one_blade(i, tip_deflection, alpha)
    % Blade number I, rotated to its azimuth, with the given tip deflection.
        a  = deg2rad(rotor_angle) - (i-1) * 2*pi / p.n_blades;
        x  =  bx * cos(a) + bz * sin(a);
        z  = -bx * sin(a) + bz * cos(a) + hub_z;
        y  =  by + tip_deflection * bend;
        tip = n_span - n_tip + 1 : n_span;
        o  = {'Alpha', alpha};
        bp = [make_part('surf', x, y, z, p.turbine_color, o{:}), ...
              make_part('surf', x(tip,:), y(tip,:), z(tip,:), p.tip_color, o{:}), ...
              make_part('fill', x(1,:),   y(1,:),   z(1,:),   p.turbine_color, o{:}), ...
              make_part('fill', x(end,:), y(end,:), z(end,:), p.turbine_color, o{:})];
    end
end
