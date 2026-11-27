%% EX1C_HAWT_TOP - Spinning HAWT rotor, seen from above (gif)
%
% A single turbine without landscape, seen straight from the top.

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
% None: only the turbine is drawn.

%% 3. Turbines ----------------------------------------------------------------
scene = add_turbine(scene, 'HAWT', ...
    'blade_length', 100);                         % rotor radius [m]

%% 4. Plot and save -----------------------------------------------------------
make_gif(scene, fullfile(root, 'output', 'ex1c_hawt_top.gif'), ...
    'view',       [0 90], ...                     % camera straight above
    'xlim',       [-100 100], ...                 % crop to the rotor
    'zlim',       [2 250], ...
    'n_frames',   62, ...                         % one rotor revolution
    'resolution', 96);                            % 96 dpi = figure size in pixels
