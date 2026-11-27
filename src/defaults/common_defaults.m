function d = common_defaults()
%COMMON_DEFAULTS  Placement and appearance parameters shared by all turbine types.
%
%   Any of these can be given to ADD_TURBINE as a name-value pair.
%   Angles are in degrees, lengths in metres.
%
%   Coordinate system: x along the row of turbines, y horizontal, z up.
%   The base of each tower sits at z = 0 (the default sea level and ground
%   height of the landscape is 20 m, see ADD_LANDSCAPE). The turbine takes
%   the water depth or ground height from the landscape under its base.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

pal = wt_palette();

% --- Placement ------------------------------------------------------------
d.x           = 0;          % position of the tower base
d.y           = 0;
d.z           = 0;
d.yaw         = 0;          % rotation of the turbine about the vertical axis
d.tilt        = 0;          % rotation of the turbine about TILT_AXIS
d.tilt_axis   = [0 1 0];    %   [0 1 0] leans the tower sideways in the rotor plane
d.rotor_angle = 0;          % azimuth of blade 1 (also the start angle of gifs)

% --- Support structure ---------------------------------------------------------
d.floater     = 'none';     % see FLOATER_DEFAULTS for the options
d.floater_yaw = 0;          % rotation of the floater about the vertical axis

% --- Platform motion (animated in gifs; still images show time = 0) ---------
% Each: amplitude, [amplitude cycles] or [amplitude cycles phase_deg],
% following amplitude*cos(2*pi*cycles*time + phase). See PLATFORM_MOTION.
d.motion_surge = 0;         % along y [m]
d.motion_sway  = 0;         % along x [m]
d.motion_heave = 0;         % along z [m]
d.motion_pitch = 0;         % about x [deg]
d.motion_roll  = 0;         % about y [deg]
d.motion_yaw   = 0;         % about z [deg]

% --- Wake (fading discs drifting downwind, see WAKE_PARTS) -------------------
d.wake           = false;
d.wake_radius    = [];      % [] = blade length (HAWT) / rotor radius (VAWT)
d.wake_start     = 20;      % distance of the first disc behind the rotor
d.wake_length    = 375;     % distance over which the discs fade out
d.wake_spacing   = 125;     % distance between discs
d.wake_expansion = 0.2;     % radius growth over wake_length (0.2 = +20 %)
d.wake_alpha     = 0.2;     % opacity of the newest disc
d.wake_cycles    = 5;       % discs released per animation loop
d.wake_color     = [0 0 0];

% --- Swept area (translucent rotor disc / cylinder) ---------------------------
d.show_swept_area  = false;
d.swept_area_alpha = 0.25;

% --- Appearance --------------------------------------------------------------
d.turbine_color = pal.white;
d.tip_color     = pal.tip;
d.floater_color = pal.steel;
d.alpha         = 1;        % transparency of the turbine (1 = opaque)
d.floater_alpha = 1;        % transparency of the floater (e.g. 0.3 for a "ghost")
d.show_mooring  = true;     % draw mooring lines / tendons
end
