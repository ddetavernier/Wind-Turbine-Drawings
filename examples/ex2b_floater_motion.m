%% EX2B_FLOATER_MOTION - Pitching floating turbine with "ghost" positions
%
% The same turbine three times at one site: upright and opaque, and
% pitched forward / backward as transparent ghosts. In a still image the
% platform motion is shown at its amplitude, so 'motion_pitch' and
% 'motion_surge' move the turbine and its floater together; mooring lines
% stay anchored.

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
scene = add_landscape(scene, 'offshore', ...
    'size',           300, ...                    % size of the sea block [m]
    'water_depth',    88, ...                     % sea depth [m]
    'ground_bottom',  -75, ...                    % bottom of the sand: thin sand layer
    'soil_thickness', 7);                         % brown soil layer below the sand [m]

%% 3. Turbines ----------------------------------------------------------------
% The turbine, shared by all three positions
turbine = {'floater',      'semi-submersible', ... % support structure
           'blade_length', 120};                   % rotor radius [m]

% How the ghost positions are drawn
ghost   = {'alpha',         0.3, ...               % transparent turbine
           'floater_alpha', 0.3, ...               % transparent floater
           'show_mooring',  false};                % no extra mooring lines

% Upright, opaque turbine
scene = add_turbine(scene, 'HAWT', turbine{:});

% Ghost 1: pitched (rotation about x) and surged (shift along y).
% A positive pitch leans the tower towards -y.
scene = add_turbine(scene, 'HAWT', turbine{:}, ghost{:}, ...
    'motion_pitch', 12, ...                       % lean [deg]
    'motion_surge', -25);                         % shift [m]

% Ghost 2: the opposite position
scene = add_turbine(scene, 'HAWT', turbine{:}, ghost{:}, ...
    'motion_pitch', -12, ...
    'motion_surge', 25);

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [90 0], ...                    % side view (from +x)
    'light_angle', [60 30], ...
    'save_png',    fullfile(root, 'output', 'ex2b_floater_motion.png'));
