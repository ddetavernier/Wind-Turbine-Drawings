%% EX2A_FLOATERS - Three floating HAWTs side by side, front view
%
% Semi-submersible, tension-leg platform and spar in the same water depth.
% Three touching sea pieces with the same depth give one continuous sea.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

%% Setup ----------------------------------------------------------------------
clear; close all; clc
root = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(fullfile(root, 'src')));

%% 1. Scene -------------------------------------------------------------------
scene = new_scene();                              % empty scene

%% 2. Landscape ---------------------------------------------------------------
scene = add_landscape(scene, 'offshore', ...
       'x', 250, ...
       'size', [750 250], ...                     % pieces touch at 250 m spacing
       'water_depth',    90, ...                  % sea depth [m]
       'ground_bottom',  -77, ...                 % bottom of the sand: thin sand layer
       'soil_thickness', 5);                      % brown soil layer below the sand [m]

%% 3. Turbines ----------------------------------------------------------------
% Left: HAWT on a semi-submersible
scene = add_turbine(scene, 'HAWT', ...
    'x',           0, ...                         % position of the tower base
    'floater',     'semi-submersible', ...        % support structure
    'rotor_angle', 10);                           % position of blade 1 [deg]

% Middle: HAWT on a tension-leg platform
scene = add_turbine(scene, 'HAWT', ...
    'x',           250, ...
    'floater',     'tension-leg', ...
    'rotor_angle', -35);

% Right: HAWT on a spar
scene = add_turbine(scene, 'HAWT', ...
    'x',           500, ...
    'floater',     'spar', ...
    'rotor_angle', 30);

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [0 0], ...                     % front view
    'light_angle', [-30 30], ...                  % light from the front left
    'save_png',    fullfile(root, 'output', 'ex2a_floaters.png'));
