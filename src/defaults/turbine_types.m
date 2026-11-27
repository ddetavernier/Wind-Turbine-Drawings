function names = turbine_types(name)
%TURBINE_TYPES  List of turbine types, or the canonical spelling of one.
%
%   names = turbine_types()          all valid type names
%   t     = turbine_types('vawt-h')  canonical name (case-insensitive,
%                                    a few old names are accepted as aliases)

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

names = {'HAWT', 'VAWT-H', 'VAWT-helix', 'VAWT-darrieus', 'kite', 'underwater-turbine'};
if nargin == 0, return; end

aliases = struct('vawt_phi', 'VAWT-darrieus', 'vawt_rot', 'VAWT-helix', ...
                 'propeller', 'underwater-turbine', 'propellor', 'underwater-turbine');

key = lower(name);
hit = strcmpi(names, key);
if any(hit)
    names = names{hit};
elseif isfield(aliases, strrep(key, '-', '_'))
    names = aliases.(strrep(key, '-', '_'));
else
    error('turbine_types:unknownType', ...
          'Unknown turbine type "%s". Valid types: %s', name, strjoin(names, ', '));
end
end
