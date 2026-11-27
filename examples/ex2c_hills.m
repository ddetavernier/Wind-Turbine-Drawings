%% EX2C_HILLS - Onshore HAWT in rolling green hills
%
% Change 'hill_seed' for other hill shapes, 'hill_height' for steeper hills
% and 'size' for the size of the block. The turbine stands on the ground
% wherever it is placed on the hills.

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
scene = add_landscape(scene, 'hills', ...
    'x', 0, 'y', -100, ...                        % centre of the hills block
    'ground_point', [0 0]);                       % ground at 20 m at the turbine

%% 3. Turbines ----------------------------------------------------------------
scene = add_turbine(scene, 'HAWT', ...
    'x', 0, 'y', 0, ...                           % 100 m off the hill centre
    'blade_length', 120, ...                      % rotor radius [m]
    'nose_length',  25.6/3);                      % shorter spinner (nacelle length / 3)

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [52 14], ...
    'light_angle', [33 30], ...
    'save_png',    fullfile(root, 'output', 'ex2c_hills.png'));
