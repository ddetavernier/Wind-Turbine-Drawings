function opts = parse_options(args, opts)
%PARSE_OPTIONS  Fill a struct of defaults from name-value pairs.
%
%   opts = parse_options({'Name', value, ...}, defaults)
%
%   Names are case-insensitive. Unknown names raise an error that lists the
%   valid ones.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if mod(numel(args), 2) ~= 0
    error('parse_options:nameValue', 'Options must be given as name-value pairs.');
end
for k = 1:2:numel(args)
    name = lower(args{k});
    if ~isfield(opts, name)
        error('parse_options:unknown', 'Unknown option "%s". Valid options: %s', ...
              args{k}, strjoin(fieldnames(opts), ', '));
    end
    opts.(name) = args{k+1};
end
end
