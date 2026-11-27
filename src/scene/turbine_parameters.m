function [p, defaults] = turbine_parameters(type, varargin)
%TURBINE_PARAMETERS  Merge defaults and user overrides into one parameter struct.
%
%   [p, defaults] = turbine_parameters(type, 'Name', value, ...)
%
%   1. common placement/appearance defaults      (COMMON_DEFAULTS)
%   2. + defaults of the turbine type             (TURBINE_DEFAULTS)
%   3. + defaults of the chosen floater           (FLOATER_DEFAULTS)
%   4. + the user's name-value overrides (unknown names raise an error;
%        landscape settings point to ADD_LANDSCAPE)
%   5. derived defaults, written as @(p) ..., are evaluated last, so they
%      follow the user's overrides (e.g. a taller tower -> larger nacelle).
%
%   Used by ADD_TURBINE and SHOW_PARAMETERS.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if mod(numel(varargin), 2) ~= 0
    error('add_turbine:nameValue', 'Parameters must be given as name-value pairs.');
end
names  = lower(varargin(1:2:end));
values = varargin(2:2:end);

type = turbine_types(type);

% The floater must be known before its defaults can be added.
floater = 'none';
k = find(strcmp(names, 'floater'), 1, 'last');
if ~isempty(k), floater = values{k}; end
floater = floater_types(floater);

defaults = merge(common_defaults(), turbine_defaults(type));
defaults = merge(defaults, floater_defaults(floater));
defaults.floater = floater;

% Settings that belong to the landscape (ADD_LANDSCAPE), not to a turbine.
landscape_names = {'landscape', 'water_depth', 'site_size', 'site_offset', ...
    'wave_height', 'wave_length', 'wave_direction', 'wave_cycles', 'sea_color', ...
    'sea_level', 'ground_bottom', 'soil_thickness', 'hill_height', ...
    'hill_wavelength', 'hill_seed', 'layer_thickness'};

% Apply overrides.
p = defaults;
for k = 1:numel(names)
    if ~isfield(p, names{k})
        if any(strcmp(names{k}, landscape_names))
            error('add_turbine:landscapeSetting', ['"%s" is a landscape setting: ' ...
                  'give it to add_landscape(scene, type, ...) instead.\nA turbine ' ...
                  'takes the water depth / ground height from the landscape ' ...
                  'under its tower base.'], names{k});
        end
        error('add_turbine:unknownParameter', ...
              ['Unknown parameter "%s" for a %s on floater "%s".\n' ...
               'Valid parameters are:\n  %s'], ...
              names{k}, type, floater, strjoin(fieldnames(p), ', '));
    end
    if strcmp(names{k}, 'floater'), continue; end
    p.(names{k}) = values{k};
end

p = resolve_derived(p);
p.type = type;
end


function a = merge(a, b)
for f = fieldnames(b).'
    a.(f{1}) = b.(f{1});
end
end


function p = resolve_derived(p)
% Evaluate @(p) ... defaults. Several passes, so derived values may depend
% on other derived values regardless of their order.
fields = fieldnames(p);
for pass = 1:numel(fields)
    pending = false;
    for k = 1:numel(fields)
        v = p.(fields{k});
        if isa(v, 'function_handle')
            try
                p.(fields{k}) = v(p);
            catch
                pending = true;          % depends on a value not resolved yet
            end
        end
    end
    if ~pending, return; end
end
error('add_turbine:derived', 'Could not resolve derived default parameters.');
end
