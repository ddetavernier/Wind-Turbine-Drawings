%% EX4A_AEROELASTIC_ROTOR - Bending blade, inflow and wake (monopile)
%
% Bottom-fixed turbine in waves. Blade 1 is drawn bent upwind, with a
% transparent "ghost" bent downwind, to show flapwise blade deflection.
% A sheared, turbulent inflow comes in from the left; the wake drifts away.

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
% A long strip of sea with waves
scene = add_landscape(scene, 'offshore', ...
    'x', 0, 'y', 850, ...                         % centre of the strip ...
    'size',           [400 1000], ...             % ... from y = 350 to 1350
    'water_depth',    88, ...                     % sea depth [m]
    'wave_height',    5, ...                      % wave amplitude [m]
    'wave_length',    2*pi*20, ...                % wave length [m]
    'ground_bottom',  -75, ...                    % bottom of the sand: thin sand layer
    'soil_thickness', 7);                         % brown soil layer below the sand [m]

%% 3. Turbines ----------------------------------------------------------------
scene = add_turbine(scene, 'HAWT', ...
    'x', 0, 'y', 750, ...                         % position of the tower base
    'floater',          'monopile', ...           % bottom-fixed (pile to the seabed)
    'tower_height',     158, ...                  % hub height [m]
    'blade_length',     120, ...                  % rotor radius [m]
    'nose_length',      31.6/3, ...               % shorter spinner (nacelle length / 3)
    'blade_deflection', [-36 0 0], ...            % blade 1 bent upwind (tip 36 m)
    'blade_ghosts',     [1 36], ...               % ghost of blade 1, bent downwind
    'wake',             true, ...                 % show the wake
    'wake_radius',      100, ...                  % radius of the first wake disc [m]
    'wake_start',       200);                     % first disc 200 m behind the rotor

%% 4. Inflow ------------------------------------------------------------------
scene = add_inflow(scene, ...
    'position',   [0 370], ...                    % foot of the wind-profile panel
    'turbulence', true);                          % turbulent structures downwind of it

%% 5. Plot and save -----------------------------------------------------------
plot_scene(scene, ...
    'view',        [52 14], ...                   % camera [azimuth elevation]
    'light_angle', [33 30], ...                   % light [azimuth elevation]
    'xlim',        [-200 200], ...                % axis limits
    'ylim',        [300 1400], ...
    'zlim',        [-100 300], ...
    'save_png',    fullfile(root, 'output', 'ex4a_aeroelastic_rotor.png'));
