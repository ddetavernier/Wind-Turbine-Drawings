%% COMBINE_ALL - Put wind turbines, floaters and landscapes together
%
% This is the main script. Build a scene in four steps:
%
%   1. scene = new_scene();                       start an empty scene
%   2. scene = add_landscape(scene, type, ...);   one line per landscape piece
%   3. scene = add_turbine(scene, type, ...);     one line per turbine
%   4. plot_scene(scene, ...);  make_gif(...)     draw / animate / save
%
% In ADD_LANDSCAPE you choose the ground: WHERE ('x','y', 'size') and WHAT
% (sea with 'water_depth' and waves, coast, flat land or hills).
% In ADD_TURBINE you choose WHERE ('x','y'), WHICH turbine (type) and on
% WHICH floater ('floater'). A turbine takes the water depth or ground
% height from the landscape under it. All dimensions have defaults - only
% give the ones you want to change.
%
%   Landscapes    : 'offshore', 'shore' (land in the sea row), 'onshore'
%                   (flat land), 'hills'
%   Turbine types : 'HAWT', 'VAWT-H', 'VAWT-helix', 'VAWT-darrieus',
%                   'kite', 'underwater-turbine'
%   Floaters      : 'none', 'monopile', 'spar', 'semi-submersible',
%                   'tension-leg', 'buoy', 'ship'
%
% Extras (see examples/ex4b_floating_turbine_flow.m):
%   waves            add_landscape(scene, 'offshore', ..., 'wave_height', 5)
%   platform motion  add_turbine(..., 'motion_pitch', 8, 'motion_heave', [6 1])
%   wake             add_turbine(..., 'wake', true)
%   inflow           scene = add_inflow(scene, 'position', [0 370], 'turbulence', true)
%
% To see every setting you can change, with its default value:
%   show_parameters('HAWT', 'semi-submersible')     a turbine on a floater
%   show_parameters('offshore')                     a landscape piece
%
% More examples are in the examples/ folder.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

%% Setup ---------------------------------------------------------------------
clear; close all; clc
root = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(root, 'src')));

%% 1. Scene -------------------------------------------------------------------
scene = new_scene();                              % empty scene

%% 2. Landscape ---------------------------------------------------------------
% One piece per site. Offshore and shore pieces form one row along x,
% joined by slopes where the water depth changes.
scene = add_landscape(scene, 'shore',    'x', 1250);                      % land
scene = add_landscape(scene, 'offshore', 'x', 1000, 'water_depth',  84);  % shallow sea [m]
scene = add_landscape(scene, 'offshore', 'x',  750);                      % 128 m (default)
scene = add_landscape(scene, 'offshore', 'x',  480);
scene = add_landscape(scene, 'offshore', 'x',  210);
scene = add_landscape(scene, 'offshore', 'x',  -40, 'water_depth', 150);  % deep sea
scene = add_landscape(scene, 'offshore', 'x', -600, 'water_depth', 150);

%% 3. Turbines ----------------------------------------------------------------
% HAWT on land at the end of the row
scene = add_turbine(scene, 'HAWT', ...
    'x',           1250, ...                      % position of the tower base
    'rotor_angle', 90);                           % position of blade 1 [deg]

% Bottom-fixed HAWT on a monopile (the pile reaches the seabed at 84 m)
scene = add_turbine(scene, 'HAWT', ...
    'x',           1000, ...
    'floater',     'monopile', ...                % bottom-fixed
    'rotor_angle', 10);

% Helical VAWT on a tension-leg platform (all defaults)
scene = add_turbine(scene, 'VAWT-helix', ...
    'x',       750, ...
    'floater', 'tension-leg');

% Twin-rotor: two tilted HAWTs sharing one semi-submersible
% (same x, y and floater = one shared floater)
scene = add_turbine(scene, 'HAWT', ...
    'x',            480, ...
    'floater',      'semi-submersible', ...
    'blade_length', 90, ...                       % rotor radius [m]
    'tilt',         30, ...                       % tower leans one way [deg]
    'rotor_angle',  40);
scene = add_turbine(scene, 'HAWT', ...
    'x',            480, ...
    'floater',      'semi-submersible', ...
    'blade_length', 90, ...
    'tilt',         -30, ...                      % ... and the other way
    'rotor_angle',  40);

% Two-bladed downwind HAWT on a spar
scene = add_turbine(scene, 'HAWT', ...
    'x',            210, ...
    'floater',      'spar', ...
    'n_blades',     2, ...                        % two-bladed rotor
    'blade_length', 95, ...                       % rotor radius [m]
    'yaw',          180, ...                      % rotor behind the tower (downwind)
    'rotor_angle',  40);

% Airborne kite on a floating buoy
scene = add_turbine(scene, 'kite', ...
    'x',       -40, ...
    'floater', 'buoy', ...
    'yaw',     -90);                              % turn the wing towards the camera

% Energy ship: a HAWT on a trimaran ...
scene = add_turbine(scene, 'HAWT', ...
    'x',       -600, ...
    'floater', 'ship', ...                        % trimaran with deck panels
    'yaw',     -70);                              % turn the rotor [deg]

% ... with two underwater turbines hanging below it
scene = add_turbine(scene, 'underwater-turbine', ...
    'x', -650, 'y', -90, 'z', 10, ...             % under the port side of the ship
    'yaw',         -90, ...
    'rotor_angle', 39);
scene = add_turbine(scene, 'underwater-turbine', ...
    'x', -650, 'y', 90, 'z', 10, ...              % under the starboard side
    'yaw',         -90, ...
    'rotor_angle', 39);

%% 4. Plot and save -----------------------------------------------------------
% Same view for the still image and the gif
plot_options = {'view',        [-42 11], ...      % camera [azimuth elevation]
                'light_angle', [-27 45], ...      % light [azimuth elevation]
                'xlim',        [-800 1350], ...   % axis limits
                'zlim',        [-200 600]};

plot_scene(scene, plot_options{:}, ...
    'save_png',   fullfile(root, 'output', 'alternative_concepts.png'), ...
    'resolution', 300);                           % PNG resolution [dpi]

% Animated gif. 'mode': 'rotor' (turning rotors), 'orbit' (camera flies
% around the scene) or 'both'.
make_gif(scene, fullfile(root, 'output', 'alternative_concepts.gif'), plot_options{:}, ...
    'mode',     'rotor', ...
    'n_frames', 36);                              % one rotor revolution in 36 frames
