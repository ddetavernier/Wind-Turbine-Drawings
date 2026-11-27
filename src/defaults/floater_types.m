function names = floater_types(name)
%FLOATER_TYPES  List of floater types, or the canonical spelling of one.
%
%   names = floater_types()             all valid floater names
%   f     = floater_types('tensionleg') canonical name (case-insensitive,
%                                       old spellings are accepted as aliases)

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

names = {'none', 'monopile', 'spar', 'semi-submersible', 'tension-leg', 'buoy', 'ship'};
if nargin == 0, return; end

aliases = struct('monopole', 'monopile', 'tensionleg', 'tension-leg', ...
                 'tlp', 'tension-leg', 'semisub', 'semi-submersible', ...
                 'semi', 'semi-submersible', 'onshore', 'none');

key = lower(name);
hit = strcmpi(names, key);
if any(hit)
    names = names{hit};
elseif isfield(aliases, strrep(key, '-', '_'))
    names = aliases.(strrep(key, '-', '_'));
else
    error('floater_types:unknownType', ...
          'Unknown floater "%s". Valid floaters: %s', name, strjoin(names, ', '));
end
end
