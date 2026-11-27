function parts = no_parts()
%NO_PARTS  Empty part array (1x0) to start collecting parts in.
%
%   parts = no_parts();
%   parts = [parts, make_part(...)];

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

parts = make_part('line', 0, 0, 0, [0 0 0]);
parts(1) = [];
end
