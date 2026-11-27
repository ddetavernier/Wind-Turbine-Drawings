%% EX4B_FLOATING_TURBINE_FLOW - Moving floating turbine with inflow and wake
%
% A floating HAWT on a semi-submersible that pitches, rolls, yaws and
% heaves in waves, a sheared and turbulent inflow from the left, and wake
% discs drifting away downwind. Saves a still image and a gif.
%
% Everything that moves completes a whole number of cycles per gif loop,
% so the gif loops seamlessly:
%   rotor 1 revolution, waves 2 periods, wake 5 discs, turbulence 1 pass,
%   platform motion 1 or 2 oscillations (second number of motion_*).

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
% A long strip of sea with waves travelling along +y
scene = add_landscape(scene, 'offshore', ...
    'x', 0, 'y', 850, ...                         % centre of the strip ...
    'size',           [400 1000], ...             % ... from y = 350 to 1350
    'water_depth',    88, ...                     % sea depth [m]
    'wave_height',    5, ...                      % wave amplitude [m]
    'wave_length',    2*pi*20, ...                % wave length [m]
    'wave_cycles',    2, ...                      % wave periods per gif loop
    'ground_bottom',  -75, ...                    % bottom of the sand: thin sand layer
    'soil_thickness', 7);                         % brown soil layer below the sand [m]

%% 3. Turbines ----------------------------------------------------------------
scene = add_turbine(scene, 'HAWT', ...
    'x', 0, 'y', 930, ...                         % position of the tower base
    'floater',      'semi-submersible', ...       % support structure
    'tower_height', 168, ...                      % hub height [m]
    'blade_length', 120, ...                      % rotor radius [m]
    'nose_length',  11.2, ...                     % shorter spinner
    ...  % platform motion: [amplitude, oscillations per gif loop]
    'motion_pitch', [8 1], ...                    % rotation about x [deg]
    'motion_roll',  [3 2], ...                    % rotation about y [deg]
    'motion_yaw',   [5 1], ...                    % rotation about z [deg]
    'motion_sway',  [1.5 1], ...                  % shift along x [m]
    'motion_surge', [1.5 2], ...                  % shift along y [m]
    'motion_heave', [6 1], ...                    % shift along z [m]
    ...  % wake behind the rotor
    'wake',         true, ...                     % show the wake
    'wake_radius',  100);                         % radius of the first wake disc [m]

%% 4. Inflow ------------------------------------------------------------------
% Log wind profile and turbulence, blowing along +y
scene = add_inflow(scene, ...
    'position',   [0 370], ...                    % foot of the wind-profile panel
    'direction',  90, ...                         % wind blows towards +y
    'width',      400, ...                        % width of the panel [m]
    'profile',    'log', ...                      % logarithmic shear profile
    'turbulence', true);                          % turbulent structures downwind of it

%% 5. Plot and save -----------------------------------------------------------
% Same view for the still image and the gif
plot_options = {'view',        [52 14], ...       % camera [azimuth elevation]
                'light_angle', [33 30], ...       % light [azimuth elevation]
                'xlim',        [-200 200], ...    % axis limits
                'ylim',        [300 1400], ...
                'zlim',        [-100 300]};

plot_scene(scene, plot_options{:}, ...
    'save_png', fullfile(root, 'output', 'ex4b_floating_turbine_flow.png'));

% 125 frames take a few minutes.
make_gif(scene, fullfile(root, 'output', 'ex4b_floating_turbine_flow.gif'), plot_options{:}, ...
    'mode',       'rotor', ...                    % everything moves, camera fixed
    'n_frames',   125, ...                        % frames per loop
    'delay',      1/15, ...                       % time between frames [s]
    'resolution', 144);                           % frame resolution [dpi]
