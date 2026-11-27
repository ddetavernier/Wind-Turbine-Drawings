function fig = plot_scene(scene, varargin)
%PLOT_SCENE  Draw all turbines, floaters, wakes, inflow and the landscape.
%
%   fig = plot_scene(scene)
%   fig = plot_scene(scene, 'Name', value, ...)
%
%   Options
%   'view'                [azimuth elevation] of the camera [deg]      ([-50 9])
%   'light_angle'         [azimuth elevation] of the light [deg]       ([-45 30])
%   'xlim','ylim','zlim'  axis limits, [] = automatic                  ([])
%   'position'            figure position in pixels; the size also sets the
%                         size of saved images, whatever the screen is
%                                                  ([85 118 1345 900])
%   'visible'             'on' or 'off' (draw without showing a window) ('on')
%   'save_png'            file name to save a PNG to, '' = do not save  ('')
%   'resolution'          PNG resolution in dpi                         (300)
%   'figure'              existing figure to draw into (it is cleared)  ([])
%   'time'                animation phase in [0 1): rotor angle, platform
%                         motion, waves, wakes and turbulence           (0)
%   'camera_view_angle'   fixed camera zoom [deg], [] = automatic      ([])
%
%   Example
%     plot_scene(scene, 'view', [-42 11], 'save_png', 'output/concepts.png');
%
%   See also NEW_SCENE, ADD_TURBINE, MAKE_GIF.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

opts = parse_options(varargin, struct( ...
    'view',               [-50 9], ...
    'light_angle',        [-45 30], ...
    'xlim',               [], ...
    'ylim',               [], ...
    'zlim',               [], ...
    'position',           [85 118 1345 900], ...
    'visible',            'on', ...
    'save_png',           '', ...
    'resolution',         300, ...
    'figure',             [], ...
    'time',               0, ...
    'camera_view_angle',  []));

% --- Figure and axes ------------------------------------------------------------
if ~isempty(opts.figure) && isgraphics(opts.figure)
    fig = opts.figure;
    clf(fig);
else
    fig = figure('Position', opts.position, 'Color', 'w', 'Visible', opts.visible);
end
% Saved images always have the size given by 'position' (at 96 pixels per
% inch), even when MATLAB shrinks the window to fit a smaller screen.
set(fig, 'PaperUnits', 'inches', 'PaperPositionMode', 'manual', ...
         'PaperPosition', [0 0 opts.position(3:4)] / 96);
ax = axes(fig);
hold(ax, 'on');

% --- Turbines, floaters, hills, wakes, inflow -------------------------------
draw_parts(ax, scene_parts(scene, opts.time));

% --- Sea / shore landscape row -----------------------------------------------
draw_landscape(ax, scene, opts.time);

% --- Camera, light and axes -----------------------------------------------------
view(ax, opts.view);          % set the 3-D view BEFORE 'axis equal', otherwise
axis(ax, 'equal');            % the limits are stretched as for a 2-D plot
lightangle(ax, opts.light_angle(1), opts.light_angle(2));
if ~isempty(opts.xlim), xlim(ax, opts.xlim); end
if ~isempty(opts.ylim), ylim(ax, opts.ylim); end
if ~isempty(opts.zlim), zlim(ax, opts.zlim); end
if ~isempty(opts.camera_view_angle), ax.CameraViewAngle = opts.camera_view_angle; end
fig.GraphicsSmoothing = 'on';
axis(ax, 'off');
hold(ax, 'off');

% --- Save -----------------------------------------------------------------------
if ~isempty(opts.save_png)
    folder = fileparts(opts.save_png);
    if ~isempty(folder) && ~isfolder(folder), mkdir(folder); end
    save_png(fig, opts.save_png, opts.resolution);
    fprintf('Saved %s\n', opts.save_png);
end
end


function save_png(fig, file, resolution)
% Print to PNG. Retry a few times: an image viewer or file preview that has
% the old file open can block writing for a moment.
for attempt = 1:5
    try
        print(fig, file, '-dpng', sprintf('-r%d', resolution));
        return
    catch err
        if attempt == 5
            error('plot_scene:save', ['Could not write %s - is it open in another ' ...
                  'program?\n%s'], file, err.message);
        end
        pause(2);
    end
end
end
