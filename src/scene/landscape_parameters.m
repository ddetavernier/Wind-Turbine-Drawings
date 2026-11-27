function [q, defaults] = landscape_parameters(type, varargin)
%LANDSCAPE_PARAMETERS  Merge landscape defaults and user settings.
%
%   [q, defaults] = landscape_parameters(type, 'Name', value, ...)
%
%   Used by ADD_LANDSCAPE and SHOW_PARAMETERS. Unknown names raise an
%   error that lists the valid ones.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if mod(numel(varargin), 2) ~= 0
    error('add_landscape:nameValue', 'Settings must be given as name-value pairs.');
end
type = lower(type);
defaults = landscape_defaults(type);

q = defaults;
for k = 1:2:numel(varargin)
    name = lower(varargin{k});
    if ~isfield(q, name)
        error('add_landscape:unknownSetting', ...
              'Unknown setting "%s" for landscape "%s".\nValid settings are:\n  %s', ...
              varargin{k}, type, strjoin(fieldnames(q), ', '));
    end
    q.(name) = varargin{k+1};
end

if isscalar(q.size), q.size = [q.size q.size]; end
if isfield(q, 'ground_point') && isempty(q.ground_point)
    q.ground_point = [q.x q.y];                  % default: centre of the piece
end
q.type = type;
end
