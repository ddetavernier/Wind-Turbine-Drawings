%% EX6A_ONSHORE_WIND_FARM - Row of turbines with wakes on flat land
%
% Shows: several wakes, one flat onshore block shared by several turbines
% (grass, sand and soil of equal thickness, set by 'layer_thickness'), and
% a gif in which the camera flies around while the rotors and wakes move
% ('mode', 'both').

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
% One flat block of land under all three turbines
scene = add_landscape(scene, 'onshore', ...
    'x', 0, 'y', 260, ...                         % centre of the block
    'size',            [280 820], ...             % block size [m]
    'layer_thickness', [8 8 8]);                  % [grass sand soil] thickness [m]

%% 3. Turbines ----------------------------------------------------------------
% Wake settings shared by all three turbines
wake = {'wake',         true, ...                 % show the wake
        'wake_length',  240, ...                  % discs fade out over 240 m
        'wake_spacing', 80, ...                   % distance between discs [m]
        'wake_cycles',  4};                       % discs released per gif loop

% Three turbines in a row along the wind (+y)
scene = add_turbine(scene, 'HAWT', ...
    'y', 0, ...                                   % position of the tower base
    wake{:});

scene = add_turbine(scene, 'HAWT', ...
    'y',           280, ...
    'rotor_angle', 40, ...                        % position of blade 1 [deg]
    wake{:});

scene = add_turbine(scene, 'HAWT', ...
    'y',           560, ...
    'rotor_angle', 80, ...
    wake{:});

%% 4. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [55 18], ...                   % camera [azimuth elevation]
    'light_angle', [33 30], ...                   % light [azimuth elevation]
    'save_png',    fullfile(root, 'output', 'ex6a_onshore_wind_farm.png'));

make_gif(scene, fullfile(root, 'output', 'ex6a_onshore_wind_farm.gif'), ...
    'view',        [55 18], ...
    'light_angle', [33 30], ...
    'mode',        'both', ...                    % rotors and wakes move, camera orbits
    'n_frames',    72, ...                        % frames per loop
    'resolution',  96);                           % 96 dpi = figure size in pixels
