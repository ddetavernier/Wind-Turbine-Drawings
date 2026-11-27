%% EX3B_FLOATING_CONCEPTS - Six concepts from deep to shallow water
%
% A kite on a buoy, a helical VAWT on a semi-submersible, an H-rotor on a
% tension-leg platform, a Darrieus on a spar, a HAWT on a monopile and a
% HAWT on land. Each landscape piece has its own water depth; the 'shore'
% piece joins the land to the sea with a sloping coast.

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
% One piece per site; pieces of different depth are joined by slopes.
scene = add_landscape(scene, 'offshore', 'x',    0, 'water_depth', 150);  % deep water
scene = add_landscape(scene, 'offshore', 'x',  250);                      % 128 m (default)
scene = add_landscape(scene, 'offshore', 'x',  500);
scene = add_landscape(scene, 'offshore', 'x',  750);
scene = add_landscape(scene, 'offshore', 'x', 1000, 'water_depth',  84);  % shallow water
scene = add_landscape(scene, 'shore',    'x', 1250);                      % land

%% 3. Turbines ----------------------------------------------------------------
% Airborne kite on a buoy
scene = add_turbine(scene, 'kite', ...
    'x',       0, ...                             % position of the tower base
    'floater', 'buoy');                           % support structure

% Helical VAWT on a semi-submersible
scene = add_turbine(scene, 'VAWT-helix', ...
    'x',       250, ...
    'floater', 'semi-submersible');

% H-rotor VAWT on a tension-leg platform
scene = add_turbine(scene, 'VAWT-H', ...
    'x',       500, ...
    'floater', 'tension-leg');

% Darrieus VAWT on a spar
scene = add_turbine(scene, 'VAWT-darrieus', ...
    'x',       750, ...
    'floater', 'spar');

% HAWT on a monopile (the pile reaches the seabed at 84 m)
scene = add_turbine(scene, 'HAWT', ...
    'x',       1000, ...
    'floater', 'monopile');

% HAWT on land at the end of the row
scene = add_turbine(scene, 'HAWT', ...
    'x', 1250);

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [-50 9], ...                   % camera [azimuth elevation]
    'light_angle', [-45 30], ...                  % light [azimuth elevation]
    'save_png',    fullfile(root, 'output', 'ex3b_floating_concepts.png'));
