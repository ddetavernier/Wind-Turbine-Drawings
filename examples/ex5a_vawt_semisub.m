%% EX5A_VAWT_SEMISUB - Spinning H-rotor VAWT on a semi-submersible (gif)
%
% Close-up in shallow water with the green-blue sea colour of the 2020
% drawings ('sea_color' is a setting of the offshore landscape).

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
    'size',          170, ...                     % small sea block, fits in the view
    'water_depth',   32, ...                      % shallow sea [m]
    'sea_color',     [77 142 150]/255, ...        % green-blue sea
    'ground_bottom', -15);                        % bottom of the sand: thin sand layer

%% 3. Turbines ----------------------------------------------------------------
scene = add_turbine(scene, 'VAWT-H', ...
    'floater', 'semi-submersible');               % support structure

%% 4. Plot and save -----------------------------------------------------------
make_gif(scene, fullfile(root, 'output', 'ex5a_vawt_semisub.gif'), ...
    'view',       [-40 18], ...                   % camera [azimuth elevation]
    'n_frames',   62, ...                         % one rotor revolution
    'resolution', 96);                            % 96 dpi = figure size in pixels
