function scene = add_inflow(scene, varargin)
%ADD_INFLOW  Show the incoming wind: shear-profile panel, arrows, turbulence.
%
%   scene = add_inflow(scene)
%   scene = add_inflow(scene, 'Name', value, ...)
%
%   Draws a translucent panel whose shape follows the wind speed profile,
%   with arrows at a grid of heights, and optionally a turbulent "cloud"
%   that drifts downwind in gifs. The wind blows towards 'direction'.
%
%   Placement
%   'position'         [x y] of the foot of the panel (centre)       ([0 0])
%   'direction'        direction the wind blows to [deg, 90 = +y]     (90)
%   'width'            width of the panel                             (400)
%   'ground_height'    z of the ground / sea surface below the panel,
%                      where the wind speed is zero                   (20)
%   'z_range'          [bottom top] of the panel; [] = 15 m to 235 m
%                      above ground_height                            ([])
%
%   Wind profile
%   'profile'          'log', 'power' or 'uniform'                    ('log')
%   'roughness'        roughness length z0 of the log profile [m]    (15)
%   'shear_exponent'   exponent of the power profile                  (0.14)
%   'arrow_length'     drawn length of the wind at the top [m]       (110)
%   'n_arrows'         [across, up] number of arrows                  ([4 5])
%   'panel_alpha'      transparency of the panel                      (0.1)
%   'color'            colour of panel, outline and arrows            (black)
%
%   Turbulence
%   'turbulence'            show turbulent structures                 (false)
%   'turbulence_start'      distance downwind of the panel [m]        (30)
%   'turbulence_length'     length of the turbulent region [m]        (300)
%   'turbulence_z'          [bottom top] heights of the region        ([50 290])
%   'turbulence_level'      iso-level 0..1 (lower = more structures)  (0.44)
%   'turbulence_alpha'      transparency of the structures            (0.03)
%   'turbulence_cycles'     times the field passes per gif loop       (1)
%   'turbulence_seed'       random seed (same seed = same picture)    (1)
%
%   Example
%     scene = add_inflow(scene, 'position', [0 370], 'turbulence', true);
%
%   See also NEW_SCENE, ADD_TURBINE, PLOT_SCENE.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

pal = wt_palette();
in = parse_options(varargin, struct( ...
    'position',          [0 0], ...
    'direction',         90, ...
    'width',             400, ...
    'ground_height',     20, ...
    'z_range',           [], ...
    'profile',           'log', ...
    'roughness',         15, ...
    'shear_exponent',    0.14, ...
    'arrow_length',      110, ...
    'n_arrows',          [4 5], ...
    'panel_alpha',       0.1, ...
    'color',             pal.flow, ...
    'turbulence',        false, ...
    'turbulence_start',  30, ...
    'turbulence_length', 300, ...
    'turbulence_z',      [50 290], ...
    'turbulence_level',  0.44, ...
    'turbulence_alpha',  0.03, ...
    'turbulence_cycles', 1, ...
    'turbulence_seed',   1));

if isempty(in.z_range)
    in.z_range = in.ground_height + [15 235];
end
if ~any(strcmp(in.profile, {'log', 'power', 'uniform'}))
    error('add_inflow:profile', 'profile must be ''log'', ''power'' or ''uniform''.');
end

% Random field for the turbulence: smoothed noise, stored twice along the
% wind direction so that it can scroll through periodically.
in.field = [];
if in.turbulence
    state = rng(in.turbulence_seed);
    noise = rand(125, 100, 100);                 % [along-wind, across, up]
    rng(state);
    in.field = smooth3([noise; noise], 'box', 5);
end

scene.inflow = in;
end
