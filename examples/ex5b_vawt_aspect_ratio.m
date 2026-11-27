%% EX5B_VAWT_ASPECT_RATIO - Wide-and-short versus narrow-and-tall H-rotor
%
% Two VAWTs with the same kind of blades but a different aspect ratio
% (blade length / rotor diameter). The translucent volume is the swept area.
% Each rotor has one hub at the tower top with one set of inclined struts.
%
% Both turbines stand on one hills block; each tower starts at the ground
% height under it.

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
% One hills block under both turbines
scene = add_landscape(scene, 'hills', ...
    'x', 110, 'y', 40, ...                        % centre, between the turbines
    'size',         [420 220], ...                % block size [m]
    'hill_height',  15, ...                       % gentle hills [m]
    'ground_point', [0 0]);                       % ground at 20 m at the first turbine

%% 3. Turbines ----------------------------------------------------------------
% Settings shared by both rotors
swept = {'show_swept_area',  true, ...            % translucent swept volume
         'swept_area_alpha', 0.2};                % its transparency
hub   = {'hub_levels', 0};                        % one hub, at the tower top

% Low aspect ratio: large radius, short blades, struts rising slightly
scene = add_turbine(scene, 'VAWT-H', ...
    'x', 0, 'y', 0, ...                           % position of the tower base
    'tower_height',        60, ...                % short tower [m]
    'rotor_radius',        100, ...               % wide rotor [m]
    'blade_length',        30, ...                % short blades [m]
    'blade_bottom_height', 73, ...                % lower blade end [m]
    'strut_angle',         15, ...                % struts rise 15 deg to the blades
    hub{:}, swept{:});

% High aspect ratio: small radius, long blades, steep struts
scene = add_turbine(scene, 'VAWT-H', ...
    'x', 220, 'y', 80, ...
    'tower_height',        70, ...
    'rotor_radius',        40, ...                % narrow rotor [m]
    'blade_length',        110, ...               % long blades [m]
    'blade_bottom_height', 53, ...
    'strut_angle',         45, ...                % steep struts
    hub{:}, swept{:});

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [-25 22], ...                  % camera [azimuth elevation]
    'light_angle', [-45 30], ...                  % light [azimuth elevation]
    'save_png',    fullfile(root, 'output', 'ex5b_vawt_aspect_ratio.png'));
