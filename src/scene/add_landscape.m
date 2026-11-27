function scene = add_landscape(scene, type, varargin)
%ADD_LANDSCAPE  Add a piece of landscape (sea, coast, flat land or hills).
%
%   scene = add_landscape(scene, type)
%   scene = add_landscape(scene, type, 'Name', value, ...)
%
%   type   'offshore', 'shore', 'onshore' or 'hills'
%
%   Like turbines, landscape is built from pieces: add one piece per site,
%   e.g. sea of different depths next to each other. Only give the settings
%   that should differ from the defaults; the most common ones are
%
%     'x', 'y'        centre of the piece                          (0, 0)
%     'size'          [size_x size_y] of the piece               (210 210)
%     'water_depth'   depth of the sea ('offshore')                  (128)
%     'wave_height'   wave amplitude ('offshore')                      (0)
%     'hill_height'   height of the hills ('hills')                   (58)
%
%   Run SHOW_PARAMETERS(type) to list all settings with their defaults.
%
%   Offshore and shore pieces form one row along x, joined by sloping
%   transitions; onshore and hills pieces are separate blocks. A turbine
%   takes the water depth or ground height from the piece under its tower
%   base, e.g. for its mooring lines, its monopile or the foot of its tower.
%
%   Example
%     scene = new_scene();
%     scene = add_landscape(scene, 'offshore', 'x',   0, 'water_depth', 150);
%     scene = add_landscape(scene, 'offshore', 'x', 250, 'water_depth',  84);
%     scene = add_landscape(scene, 'shore',    'x', 500);
%
%   See also NEW_SCENE, ADD_TURBINE, LANDSCAPE_DEFAULTS.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

q = landscape_parameters(type, varargin{:});
scene.landscapes{end+1} = q;
end
