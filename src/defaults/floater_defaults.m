function d = floater_defaults(type)
%FLOATER_DEFAULTS  Default dimensions for each support structure.
%
%   d = floater_defaults(type)
%
%   Available types
%     'none'              onshore / no support structure
%     'monopile'          bottom-fixed pile (reaches down to the seabed)
%     'spar'              deep-draft floating spar buoy with mooring lines
%     'semi-submersible'  three-column floater with braces and mooring lines
%     'tension-leg'       tension-leg platform with vertical tendons
%     'buoy'              wide floating disc (used for the kite)
%     'ship'              trimaran with deck panels and containers
%
%   Most sizes are derived from the turbine tower (p.tower_radius,
%   p.tower_height), so the floater scales with the turbine you put on it.
%   Lengths in metres. The water depth belongs to the landscape, see
%   LANDSCAPE_DEFAULTS.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

switch type

    case 'none'
        d.transition_piece = false;

    case 'monopile'
        d.floater_radius   = @(p) p.tower_radius;
        d.floater_draft    = @(p) 0.25 * p.tower_height;    % yellow part below the tower
        d.transition_piece = true;                          % yellow bottom part of the tower

    case 'spar'
        d.floater_radius         = @(p) p.tower_radius;
        d.floater_draft          = @(p) 0.25 * p.tower_height;
        d.floater_ballast_radius = @(p) 1.7 * p.floater_radius;
        d.mooring_spread         = 50;                      % horizontal reach of each mooring line
        d.transition_piece       = true;

    case 'semi-submersible'
        d.floater_radius          = 10;                     % column radius
        d.floater_height          = 30;                     % column height
        d.floater_column_distance = 50;                     % centre to column axis
        d.floater_n_columns       = 3;
        d.floater_brace_radius    = 1.6;
        d.mooring_spread          = 50;
        d.transition_piece        = true;

    case 'tension-leg'
        d.floater_radius     = @(p) p.tower_radius;
        d.floater_draft      = @(p) 0.1 * p.tower_height;
        d.floater_leg_length = @(p) 10 * p.tower_radius;
        d.transition_piece   = true;

    case 'buoy'
        d.floater_radius   = @(p) 5.5 * p.tower_radius;
        d.floater_height   = @(p) 0.65 * p.tower_height;
        d.floater_top      = @(p) 25 + 0.1 * p.floater_height;  % z of the top of the disc
        d.mooring_spread   = 50;
        d.transition_piece = true;

    case 'ship'
        d.floater_length   = @(p) 0.8 * p.tower_height;    % half-length of the side hulls
        d.floater_width    = @(p) 1.8 * p.floater_length;  % distance between the side hulls
        d.floater_height   = @(p) 0.15 * p.floater_length; % hull height
        d.transition_piece = false;

    otherwise
        error('floater_defaults:unknownType', ...
              'Unknown floater "%s". Valid floaters: %s', type, ...
              strjoin(floater_types(), ', '));
end
end
