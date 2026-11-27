%% EX1A_HAWT_FRONT - Spinning HAWT rotor, seen from the front (gif)
%
% A single turbine without landscape; the tower is cut off by the z-limits.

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
make_gif(scene, fullfile(root, 'output', 'ex1a_hawt_front.gif'), ...
    'view',       [0 0], ...                      % camera in front of the rotor
    'xlim',       [-100 100], ...                 % crop to the rotor ...
    'zlim',       [2 250], ...                    % ... and cut off the tower foot
    'n_frames',   62, ...                         % one rotor revolution
    'resolution', 96);                            % 96 dpi = figure size in pixels
