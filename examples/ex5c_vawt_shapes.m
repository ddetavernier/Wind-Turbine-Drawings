%% EX5C_VAWT_SHAPES - Helical H-rotor next to a Darrieus and X-strutted rotor, on hills
%
% Three vertical-axis rotors on one hills block (belonging to the first
% turbine). The right rotor has two strut sets on one hub: one rising and
% one falling.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

%% Setup ---------------------------------------------------------------------
clear; close all; clc
root = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(fullfile(root, 'src')));

%% 1. Scene -------------------------------------------------------------------
scene = new_scene();                              % empty scene

%% 2. Landscape ---------------------------------------------------------------
% One long hills block under all three turbines
scene = add_landscape(scene, 'hills', ...
    'x', 150, 'y', 0, ...                         % centre of the block
    'size',         [600 160], ...                % block size [m]
    'hill_height',  15, ...                       % gentle hills [m]
    'ground_point', [0 0]);                       % ground at 20 m at the left turbine

%% 3. Turbines ----------------------------------------------------------------
% Left: helical rotor (all defaults)
scene = add_turbine(scene, 'VAWT-helix', ...
    'x', 0);                                      % position of the tower base

% Middle: Darrieus rotor (all defaults)
scene = add_turbine(scene, 'VAWT-darrieus', ...
    'x', 170);

% Right: X-struts from one hub
scene = add_turbine(scene, 'VAWT-H', ...
    'x',                   2*170, ...
    'tower_height',        110, ...               % [m]
    'blade_length',        95, ...                % [m]
    'blade_bottom_height', 70, ...                % lower blade end [m]
    'hub_levels',          [0 0], ...             % two strut sets on the same hub ...
    'strut_angle',         35);                   % ... one rising, one falling 35 deg

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [-15 10], ...                  % camera [azimuth elevation]
    'light_angle', [-45 30], ...                  % light [azimuth elevation]
    'save_png',    fullfile(root, 'output', 'ex5c_vawt_shapes.png'));
