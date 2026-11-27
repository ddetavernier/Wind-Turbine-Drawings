%% EX3A_ALTERNATIVE_CONCEPTS - Row of alternative wind energy concepts
%
% Energy ship, kite, two-bladed downwind HAWT, twin-rotor, helical VAWT,
% monopile and a HAWT on the shore, from deep water to land. Saves a still
% image (png) and the same view with turning rotors (gif).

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
% One piece per site, from deep water to land. The pieces form one row,
% joined by slopes where the depth changes.
scene = add_landscape(scene, 'offshore', 'x', -600, 'water_depth', 150);  % ship
scene = add_landscape(scene, 'offshore', 'x',  -40, 'water_depth', 150);  % kite
scene = add_landscape(scene, 'offshore', 'x',  210, 'water_depth', 128);  % spar (128 m)
scene = add_landscape(scene, 'offshore', 'x',  480, 'water_depth', 128);  % twin-rotor
scene = add_landscape(scene, 'offshore', 'x',  750, 'water_depth', 128);  % tension-leg
scene = add_landscape(scene, 'offshore', 'x', 1000, 'water_depth',  84);  % monopile
scene = add_landscape(scene, 'shore',    'x', 1250);  % land

%% 3. Turbines ----------------------------------------------------------------
% Energy ship: a HAWT on a trimaran ...
scene = add_turbine(scene, 'HAWT', ...
    'x',       -600, ...                          % position of the tower base
    'floater', 'ship', ...                        % trimaran with deck panels
    'yaw',     -70);                              % turn the rotor [deg]

% ... with two underwater turbines hanging below it
scene = add_turbine(scene, 'underwater-turbine', ...
    'x', -650, 'y', -90, 'z', 10, ...             % under the port side of the ship
    'yaw',         -90, ...
    'rotor_angle', 39);                           % position of blade 1 [deg]
scene = add_turbine(scene, 'underwater-turbine', ...
    'x', -650, 'y', 90, 'z', 10, ...              % under the starboard side
    'yaw',         -90, ...
    'rotor_angle', 39);

% Airborne kite on a floating buoy
scene = add_turbine(scene, 'kite', ...
    'x',       -40, ...
    'floater', 'buoy', ...
    'yaw',     -90);                              % turn the wing towards the camera

% Two-bladed downwind HAWT on a spar
scene = add_turbine(scene, 'HAWT', ...
    'x',            210, ...
    'floater',      'spar', ...
    'n_blades',     2, ...                        % two-bladed rotor
    'blade_length', 95, ...                       % rotor radius [m]
    'yaw',          180, ...                      % rotor behind the tower (downwind)
    'rotor_angle',  40);

% Twin-rotor: two tilted HAWTs sharing one semi-submersible
% (same x, y and floater = one shared floater)
scene = add_turbine(scene, 'HAWT', ...
    'x',            480, ...
    'floater',      'semi-submersible', ...
    'blade_length', 90, ...
    'tilt',         30, ...                       % tower leans one way [deg]
    'rotor_angle',  40);
scene = add_turbine(scene, 'HAWT', ...
    'x',            480, ...
    'floater',      'semi-submersible', ...
    'blade_length', 90, ...
    'tilt',         -30, ...                      % ... and the other way
    'rotor_angle',  40);

% Helical VAWT on a tension-leg platform (all defaults)
scene = add_turbine(scene, 'VAWT-helix', ...
    'x',       750, ...
    'floater', 'tension-leg');

% Bottom-fixed HAWT on a monopile (the pile reaches the seabed at 84 m)
scene = add_turbine(scene, 'HAWT', ...
    'x',           1000, ...
    'floater',     'monopile', ...
    'rotor_angle', 10);

% HAWT on the shore at the end of the row
scene = add_turbine(scene, 'HAWT', ...
    'x',           1250, ...
    'rotor_angle', 90);

%% 4. Plot and save -----------------------------------------------------------
% Same view for the still image and the gif
plot_options = {'view',        [-42 11], ...      % camera [azimuth elevation]
                'light_angle', [-27 45], ...      % light [azimuth elevation]
                'xlim',        [-800 1350], ...   % axis limits
                'zlim',        [-200 600]};

plot_scene(scene, plot_options{:}, ...
    'save_png', fullfile(root, 'output', 'ex3a_alternative_concepts.png'));

make_gif(scene, fullfile(root, 'output', 'ex3a_alternative_concepts.gif'), plot_options{:}, ...
    'n_frames', 36);                              % one rotor revolution in 36 frames
