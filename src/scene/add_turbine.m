function scene = add_turbine(scene, type, varargin)
%ADD_TURBINE  Add a turbine (with its floater) to a scene.
%
%   scene = add_turbine(scene, type)
%   scene = add_turbine(scene, type, 'Name', value, ...)
%
%   type   'HAWT', 'VAWT-H', 'VAWT-helix', 'VAWT-darrieus', 'kite' or
%          'underwater-turbine'
%
%   Everything else is optional: only give the parameters you want to differ
%   from the defaults. The most common ones are
%
%     'x', 'y'       position of the tower base [m]                  (0, 0)
%     'floater'      'none', 'monopile', 'spar', 'semi-submersible',
%                    'tension-leg', 'buoy' or 'ship'                 ('none')
%     'yaw'          rotate the turbine about the vertical [deg]     (0)
%     'rotor_angle'  position of blade 1 [deg]                       (0)
%
%   plus every dimension of the chosen turbine and floater, e.g.
%   'tower_height', 'blade_length', 'n_blades', 'floater_radius', ...
%   Run SHOW_PARAMETERS(type, floater) to list all of them with defaults.
%
%   The landscape is added separately with ADD_LANDSCAPE. A turbine takes
%   the water depth (for mooring lines and monopiles) or the ground height
%   (for the foot of the tower) from the landscape under its tower base.
%
%   Two turbines at exactly the same (x, y) with the same floater share one
%   floater (e.g. a twin-rotor on one platform).
%
%   Example
%     scene = new_scene();
%     scene = add_landscape(scene, 'offshore', 'x', 0, 'water_depth', 100);
%     scene = add_turbine(scene, 'HAWT', 'x', 0, 'floater', 'spar');
%     plot_scene(scene);
%
%   See also NEW_SCENE, ADD_LANDSCAPE, PLOT_SCENE, SHOW_PARAMETERS.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

p = turbine_parameters(type, varargin{:});
scene.turbines{end+1} = p;
end
