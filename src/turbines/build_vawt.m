function parts = build_vawt(p, rotor_angle)
%BUILD_VAWT  Blades, hubs and struts of a vertical-axis turbine (local frame).
%
%   parts = build_vawt(p, rotor_angle)
%
%   Handles all VAWT types through the parameters:
%     blade_shape = 'straight'  H-rotor (with helix_angle > 0: helical rotor)
%     blade_shape = 'darrieus'  curved phi-shaped blades
%
%   p            parameter struct (see TURBINE_DEFAULTS 'VAWT-H')
%   rotor_angle  azimuth of blade 1 [deg]
%
%   The tower itself is added by BUILD_TURBINE.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

L     = p.blade_length;
R     = p.rotor_radius;
c     = p.blade_chord;
g     = p.blade_bottom_height;
theta = -deg2rad(rotor_angle);                 % VAWTs turn the other way round
white = {'Alpha', p.alpha};

% --- Blade cross-section and its radius along the span ------------------------
af = load_airfoil(p.airfoil);
af = [af; af(1,:)];                                     % close the contour

if isnumeric(p.blade_shape)                    % user profile [h/L, r/R]
    shape  = sortrows(p.blade_shape, 1);
    n_span = 40;
    zeta   = linspace(0, L, n_span).';
    r_loc  = interp1(shape(:,1) * L, shape(:,2) * R, zeta, 'pchip');
else
    switch p.blade_shape
        case 'straight'
            n_span = 10;
            zeta   = linspace(0, L, n_span).';
            r_loc  = R * ones(n_span, 1);
        case 'darrieus'
            n_span = 20;
            zeta   = linspace(0, L, n_span).';
            [h_n, r_n] = darrieus_shape();
            r_loc  = interp1(h_n * L, r_n * R, zeta);
        otherwise
            error('build_vawt:badShape', ['blade_shape must be ''straight'', ' ...
                  '''darrieus'' or an [h r] profile matrix.']);
    end
end
helix = linspace(0, deg2rad(p.helix_angle), n_span).';   % twist along the span

bx = repmat(af(:,1).' * c - p.blade_attachment * c, n_span, 1);
by = af(:,2).' * c - r_loc;
bz = repmat(zeta + g, 1, size(af, 1));

% --- Copy the blade around the tower -----------------------------------------
parts = no_parts();
for i = 1:p.n_blades
    a = theta - (i-1) * 2*pi / p.n_blades + helix;      % one angle per span section
    x =  bx .* cos(a) + by .* sin(a);
    y = -bx .* sin(a) + by .* cos(a);
    z =  bz;

    parts = [parts, ...
        make_part('surf', x, y, z, p.turbine_color, white{:}), ...
        make_part('surf', x(1:2,:),       y(1:2,:),       z(1:2,:),       p.tip_color, white{:}), ...
        make_part('surf', x(end-1:end,:), y(end-1:end,:), z(end-1:end,:), p.tip_color, white{:}), ...
        make_part('fill', x(1,:),   y(1,:),   z(1,:),   p.turbine_color, white{:}), ...
        make_part('fill', x(end,:), y(end,:), z(end,:), p.turbine_color, white{:})]; %#ok<AGROW>
end

% --- Swept area: the surface the blades sweep through -------------------------
if p.show_swept_area
    pal = wt_palette();
    th  = linspace(0, 2*pi, 100);
    sa  = {'Alpha', p.swept_area_alpha};
    parts = [parts, make_part('surf', r_loc * cos(th), r_loc * sin(th), ...
                              repmat(zeta + g, 1, numel(th)), pal.swept, sa{:})];
    for e = [1, n_span]                          % close flat ends
        if r_loc(e) > 0.05 * R
            parts(end+1) = make_part('fill', r_loc(e) * cos(th), r_loc(e) * sin(th), ...
                                     zeta(e) + g + 0*th, pal.swept, sa{:}); %#ok<AGROW>
        end
    end
end

% --- Hubs: rounded polygons around the tower ----------------------------------
n_sides = p.hub_sides;
phi     = (0:n_sides-1).' * 2*pi / n_sides;
outline = rounded_polygon(p.hub_radius * [cos(phi), sin(phi)], 0.25);
outline = [outline; outline(1,:)];

hx0 = repmat(outline(:,1).', 2, 1);
hy0 = repmat(outline(:,2).', 2, 1);
hx  =  hx0 * cos(theta) + hy0 * sin(theta);
hy  = -hx0 * sin(theta) + hy0 * cos(theta);

hub_height = p.hub_radius;                        % hubs are as tall as they are wide
for level = p.hub_levels(:).'
    z0 = p.tower_height - L * level;
    hz = repmat([z0; z0 + hub_height], 1, size(hx, 2));
    parts = [parts, ...
        make_part('surf', hx, hy, hz, p.turbine_color, white{:}), ...
        make_part('fill', hx(1,:), hy(1,:), hz(1,:), p.turbine_color, white{:}), ...
        make_part('fill', hx(2,:), hy(2,:), hz(2,:), p.turbine_color, white{:})]; %#ok<AGROW>
end

% --- Struts: one set per hub, from the tower to the blades --------------------
if p.show_struts
    saf     = load_airfoil(p.strut_airfoil);
    sc      = p.strut_chord;
    tilt    = deg2rad(p.strut_angle);
    s_len   = (R - p.tower_radius) / cos(tilt);
    s_zeta  = linspace(0, s_len, 10).';

    sx0 = repmat((saf(:,1).' - 0.5) * sc, numel(s_zeta), 1);
    sy0 = repmat(saf(:,2).' * sc,         numel(s_zeta), 1);
    sz0 = repmat(s_zeta, 1, size(saf, 1));

    for k = 1:numel(p.hub_levels)
        beta    = pi/2 + (2*(k > 1) - 1) * tilt;  % first set tilts one way, others the other
        z_strut = p.tower_height - L * p.hub_levels(k) + hub_height / 2;
        ty = sy0 * cos(beta) - sz0 * sin(beta) - p.tower_radius;
        tz = sy0 * sin(beta) + sz0 * cos(beta) + z_strut;

        % Follow the helical twist of the blades at the strut height.
        frac = min(max((z_strut - g) / L, 0), 1);
        twist = frac * deg2rad(p.helix_angle);

        for i = 1:p.n_blades
            a = theta - (i-1) * 2*pi / p.n_blades + twist;
            x =  sx0 * cos(a) + ty * sin(a);
            y = -sx0 * sin(a) + ty * cos(a);
            parts(end+1) = make_part('surf', x, y, tz, p.turbine_color, white{:}); %#ok<AGROW>
        end
    end
end
end


function [h, r] = darrieus_shape()
% Normalised troposkien-like blade shape: height / blade length versus
% radius / rotor radius.
r = [0; 0.432; 2.086; 5.11; 8.978; 13.022; 16.546; 18.936; 20; 18.936; ...
     16.546; 13.022; 8.978; 5.11; 2.086; 0.432; 0] / 20;
h = [0; 0.218; 1.084; 2.774; 5.218; 8.308; 11.91; 15.864; 20; 24.136; ...
     28.09; 31.692; 34.782; 37.226; 38.918; 39.782; 40] / 40;
end
