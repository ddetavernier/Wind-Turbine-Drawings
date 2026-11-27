function scene = new_scene()
%NEW_SCENE  Start an empty scene.
%
%   scene = new_scene()
%
%   Then add the landscape pieces, the turbines and (optionally) the inflow:
%
%     scene = new_scene();
%     scene = add_landscape(scene, 'offshore', ...);
%     scene = add_turbine(scene, 'HAWT', ...);
%     scene = add_inflow(scene, ...);
%     plot_scene(scene);
%
%   See also ADD_LANDSCAPE, ADD_TURBINE, ADD_INFLOW, PLOT_SCENE, MAKE_GIF.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

scene.landscapes = {};
scene.turbines   = {};
scene.inflow     = [];
end
