function make_gif(scene, filename, varargin)
%MAKE_GIF  Animate a scene and save it as a looping gif.
%
%   make_gif(scene, filename)
%   make_gif(scene, filename, 'Name', value, ...)
%
%   Options
%   'mode'        'rotor'  - everything moves through one animation    ('rotor')
%                            loop: rotors turn one revolution, and
%                            platform motion, waves, wakes and
%                            turbulence complete their cycles
%                 'orbit'  - the camera flies once around the scene
%                 'both'   - both at the same time
%   'n_frames'    number of frames                                   (36)
%   'delay'       time between frames [s]                            (1/15)
%   'resolution'  frame resolution in dpi                            (100)
%
%   All other options (e.g. 'view', 'zlim', 'light_angle') are passed on to
%   PLOT_SCENE. Frames are rendered off-screen.
%
%   Example
%     make_gif(scene, 'output/rotating.gif', 'mode', 'rotor', 'n_frames', 48);
%
%   See also PLOT_SCENE.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

gif_opts = struct('mode', 'rotor', 'n_frames', 36, 'delay', 1/15, 'resolution', 100);
[gif_opts, plot_args] = split_options(varargin, gif_opts);

view0 = [-50 9];
k = find(strcmpi(plot_args(1:2:end), 'view'), 1, 'last');
if ~isempty(k), view0 = plot_args{2*k}; end

folder = fileparts(filename);
if ~isempty(folder) && ~isfolder(folder), mkdir(folder); end

% Animation time and camera azimuth of every frame.
n        = gif_opts.n_frames;
phase    = (0:n-1) / n;
animate  = any(strcmp(gif_opts.mode, {'rotor', 'both'}));
orbit    = any(strcmp(gif_opts.mode, {'orbit', 'both'}));
times    = phase * animate;
azimuths = view0(1) + 360 * phase * orbit;

% Keep the picture still: use the same axis limits in every frame, large
% enough for all frames (user-given limits take priority) ...
names   = {'xlim', 'ylim', 'zlim'};
missing = ~cellfun(@(nm) any(strcmpi(plot_args(1:2:end), nm)), names);
if any(missing)
    lim = scene_bounds(scene, unique(times));
    for a = find(missing)
        plot_args(end+1:end+2) = {names{a}, lim(2*a-1:2*a)};
    end
end

% ... and, when the camera orbits, one fixed zoom: the widest one needed
% over all frames. (Without orbit the automatic zoom is already constant
% with fixed limits, and it fills the window better.)
fig = plot_scene(scene, plot_args{:}, 'view', view0, 'visible', 'off');
zoom_angle = [];
if orbit
    ax = findobj(fig, 'Type', 'axes');
    zoom_angle = 0;
    for az = unique(azimuths)
        view(ax, az, view0(2));
        drawnow;
        zoom_angle = max(zoom_angle, ax.CameraViewAngle);
    end
end

for i = 1:n
    fig = plot_scene(scene, plot_args{:}, 'view', [azimuths(i) view0(2)], ...
                     'visible', 'off', 'figure', fig, ...
                     'time', times(i), ...
                     'camera_view_angle', zoom_angle);

    rgb = print(fig, '-RGBImage', sprintf('-r%d', gif_opts.resolution));
    [img, map] = rgb2ind(rgb, 256);
    if i == 1
        imwrite(img, map, filename, 'gif', 'LoopCount', Inf, 'DelayTime', gif_opts.delay);
    else
        imwrite(img, map, filename, 'gif', 'WriteMode', 'append', 'DelayTime', gif_opts.delay);
    end
    fprintf('Frame %d/%d\n', i, n);
end
close(fig);
fprintf('Saved %s\n', filename);
end


function [opts, rest] = split_options(args, opts)
% Take the options known in OPTS out of ARGS; return the others unchanged.
rest = {};
for k = 1:2:numel(args)
    name = lower(args{k});
    if isfield(opts, name)
        opts.(name) = args{k+1};
    else
        rest(end+1:end+2) = args(k:k+1); %#ok<AGROW>
    end
end
end
