function d = turbine_defaults(type)
%TURBINE_DEFAULTS  Default dimensions for each turbine type.
%
%   d = turbine_defaults(type)
%
%   Available types
%     'HAWT'                horizontal-axis wind turbine (3 blades, upwind)
%     'VAWT-H'              H-rotor vertical-axis turbine with straight blades
%     'VAWT-helix'          H-rotor with helically twisted blades
%     'VAWT-darrieus'       Darrieus / phi-rotor with curved blades
%     'kite'                airborne kite tethered to a mast
%     'underwater-turbine'  small HAWT hanging below a ship (negative tower height)
%
%   Lengths in metres, angles in degrees.
%   Values written as @(p) ... are DERIVED from other parameters; they are
%   evaluated after your overrides, so e.g. changing 'tower_height' also
%   rescales the nacelle unless you set the nacelle size yourself.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

switch type

    % ------------------------------------------------------------------------
    case 'HAWT'
        d.tower_radius          = 5;
        d.tower_height          = 128;        % = hub height
        d.blade_length          = 80;         % = rotor radius
        d.n_blades              = 3;
        d.airfoil               = 'NACA0018.foil';
        d.blade_chord_scale     = 1;          % multiplies the NREL-5MW chord distribution
        d.blade_thickness_scale = 3;          % exaggerates airfoil thickness for visibility
        d.rotor_overhang        = @(p) 2.3 * p.tower_radius;   % rotor plane distance in front of tower
        d.nacelle_length        = @(p) 0.2 * p.tower_height;
        d.nacelle_width         = @(p) 0.1 * p.tower_height;
        d.nacelle_height        = @(p) 0.1 * p.tower_height;
        d.nose_offset           = @(p) -p.nacelle_length / 4; % y-position of the spinner centre
        d.nose_length           = @(p) p.nacelle_length / 2;  % half-length of the spinner
        d.blade_deflection      = 0;   % tip deflection [m], + = downwind; scalar or one per blade
        d.blade_ghosts          = [];  % extra transparent blades: rows [blade_number, tip_deflection]
        d.ghost_alpha           = 0.3; % transparency of those ghost blades

    % ------------------------------------------------------------------------
    case 'underwater-turbine'
        % Same geometry as the HAWT, scaled down and hanging downwards
        % (negative tower height) - used below the energy ship.
        d = turbine_defaults('HAWT');
        d.tower_radius      = 2;
        d.tower_height      = -28.4;
        d.blade_length      = 32;
        d.blade_chord_scale = 3;
        d.rotor_overhang    = @(p) 7 * p.tower_radius;
        d.nacelle_length    = @(p) 0.5 * p.tower_height;
        d.nacelle_width     = @(p) 0.4 * p.tower_height;
        d.nacelle_height    = @(p) 0.4 * p.tower_height;
        d.nose_offset       = @(p) 0.75 * p.nacelle_length;

    % ------------------------------------------------------------------------
    case 'VAWT-H'
        d.tower_radius        = 5;
        d.tower_height        = 128;
        d.rotor_radius        = 50;
        d.blade_length        = 100;          % vertical length of the blades
        d.blade_chord         = @(p) 0.08 * p.rotor_radius;
        d.n_blades            = 3;
        d.airfoil             = 'NACA0018.foil';
        d.blade_attachment    = 0.5;          % chordwise attachment point [fraction of chord]
        d.blade_bottom_height = @(p) p.tower_height - 2*p.blade_length/3 + 2.5;
        d.blade_shape         = 'straight';   % 'straight' | 'darrieus' | [h r] profile:
                                              %   columns height/blade_length and
                                              %   radius/rotor_radius, both 0..1
        d.helix_angle         = 0;            % twist of each blade from bottom to top
        d.hub_radius          = @(p) 1.2 * p.tower_radius;
        d.hub_sides           = @(p) 4 * p.n_blades;   % hubs are rounded polygons
        d.hub_levels          = [0, 1/3];     % hub positions below tower top [fraction of blade length]
        d.show_struts         = true;         % one set of struts per hub
        d.strut_airfoil       = 'NACA0050.foil';
        d.strut_chord         = @(p) 0.7 * p.blade_chord;
        d.strut_angle         = 0;            % strut inclination (opposite sign per hub)

    case 'VAWT-helix'
        d = turbine_defaults('VAWT-H');
        d.rotor_radius = 60;
        d.blade_length = 120;
        d.helix_angle  = 60;

    case 'VAWT-darrieus'
        d = turbine_defaults('VAWT-H');
        d.tower_radius        = 4;
        d.tower_height        = 190;
        d.rotor_radius        = 55;
        d.blade_length        = 125;
        d.blade_chord         = @(p) 0.1 * p.rotor_radius;
        d.blade_bottom_height = @(p) p.tower_height - 2*p.blade_length/3 - 40;
        d.blade_shape         = 'darrieus';
        d.hub_levels          = [0.02, 0.97];
        d.show_struts         = false;

    % ------------------------------------------------------------------------
    case 'kite'
        % The "tower" is the short mast on the buoy that holds the tether.
        d.tower_radius  = 10;
        d.tower_height  = 40;
        d.tower_top_cap = true;
        d.wing_size     = 50;          % half-span = 1.2*wing_size, arch height = wing_size
        d.wing_altitude = 390;         % height of the wing above the tower base
        d.wing_offset   = 40;          % horizontal (y) offset of the wing from the mast

    otherwise
        error('turbine_defaults:unknownType', ...
              'Unknown turbine type "%s". Valid types: %s', type, ...
              strjoin(turbine_types(), ', '));
end

if ~isfield(d, 'tower_top_cap'), d.tower_top_cap = false; end
end
