function part = make_part(kind, x, y, z, color, varargin)
%MAKE_PART  Create one drawable piece of geometry.
%
%   part = make_part(kind, x, y, z, color)
%   part = make_part(..., 'Edge', edgeColor, 'Alpha', a, 'Lighting', mode, ...)
%
%   Every builder in this toolbox (turbines, floaters, wakes, inflow)
%   returns a row vector of these parts. They are only turned into graphics
%   objects at the very end by DRAW_PARTS, which keeps geometry and plotting
%   separate and makes it trivial to move/rotate a whole turbine with
%   TRANSFORM_PARTS.
%
%   kind     'surf'  : a surface grid (x, y, z are matrices)
%            'fill'  : a flat closed polygon, e.g. an end cap (x, y, z are vectors)
%            'line'  : one or more 3-D lines (matrices are drawn column by column)
%            'patch' : a triangulated mesh; x, y, z are vertex columns and the
%                      'Faces' option gives the connectivity
%   color    RGB triplet in [0 1]
%
%   Options
%   'Edge'      edge colour of surfaces/fills          (default 'none')
%   'Alpha'     face transparency, 0..1                 (default 1)
%   'EdgeAlpha' edge transparency, 0..1                 (default 1)
%   'Lighting'  'default' | 'steel' | 'nature'          (default 'default')
%   'LineWidth' line width for kind 'line'              (default 1)
%   'Faces'     face list for kind 'patch'              (default [])
%   'Tag'       free label, e.g. 'mooring' (mooring lines stay anchored
%               to the seabed when the platform moves)  (default '')

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

opts = struct('Edge', 'none', 'Alpha', 1, 'EdgeAlpha', 1, 'Lighting', 'default', ...
              'LineWidth', 1, 'Faces', [], 'Tag', '');
for k = 1:2:numel(varargin)
    name = varargin{k};
    if ~isfield(opts, name)
        error('make_part:badOption', 'Unknown option "%s".', name);
    end
    opts.(name) = varargin{k+1};
end

part = struct('kind', kind, 'x', x, 'y', y, 'z', z, 'color', color, ...
              'edge', opts.Edge, 'alpha', opts.Alpha, 'edgealpha', opts.EdgeAlpha, ...
              'lighting', opts.Lighting, 'linewidth', opts.LineWidth, ...
              'faces', opts.Faces, 'tag', opts.Tag);
end
