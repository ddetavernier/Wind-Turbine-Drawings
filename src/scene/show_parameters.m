function show_parameters(type, floater)
%SHOW_PARAMETERS  Print every setting of a turbine or landscape with its default.
%
%   show_parameters()                  list the available types
%   show_parameters('HAWT')            a HAWT without floater (ADD_TURBINE)
%   show_parameters('HAWT', 'spar')    ... on a spar
%   show_parameters('hills')           a hills landscape piece (ADD_LANDSCAPE)
%
%   Derived defaults are shown with their formula and the value they get
%   with all other parameters at their defaults.
%   Inflow options: see HELP ADD_INFLOW.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

landscapes = {'offshore', 'shore', 'onshore', 'hills'};
if nargin == 0
    fprintf('Turbine types : %s\n', strjoin(turbine_types(), ', '));
    fprintf('Floater types : %s\n', strjoin(floater_types(), ', '));
    fprintf('Landscapes    : %s\n', strjoin(landscapes, ', '));
    return
end

if any(strcmpi(type, landscapes))                 % a landscape piece
    [~, defaults] = landscape_parameters(type);
    fprintf('\nSettings of a "%s" landscape piece (add_landscape)\n', lower(type));
    fprintf('%s\n', repmat('-', 1, 72));
    for f = fieldnames(defaults).'
        fprintf('  %-26s %s\n', f{1}, value_to_text(defaults.(f{1})));
    end
    fprintf('\n');
    return
end

if nargin < 2, floater = 'none'; end
[p, defaults] = turbine_parameters(type, 'floater', floater);
fprintf('\nParameters of a %s on floater "%s"\n', p.type, p.floater);
fprintf('%s\n', repmat('-', 1, 72));
for f = fieldnames(defaults).'
    name = f{1};
    d = defaults.(name);
    if isa(d, 'function_handle')
        formula = regexprep(func2str(d), {'^@\(p\)', 'p\.'}, {'', ''});
        fprintf('  %-26s %-14s = %s\n', name, value_to_text(p.(name)), formula);
    else
        fprintf('  %-26s %s\n', name, value_to_text(d));
    end
end
fprintf('\n');
end


function s = value_to_text(v)
if ischar(v)
    s = ['''' v ''''];
elseif islogical(v)
    s = mat2str(v);
elseif isnumeric(v) && isscalar(v)
    s = num2str(v, 4);
else
    s = mat2str(v, 3);
end
end
