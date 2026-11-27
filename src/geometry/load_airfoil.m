function af = load_airfoil(name)
%LOAD_AIRFOIL  Read an airfoil coordinate file (two columns: x/c, y/c).
%
%   af = load_airfoil('NACA0018.foil')
%
%   The name is first looked up in <toolbox>/data/airfoils, then on the
%   MATLAB path / as a full file path, so users can supply their own files.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

here    = fileparts(mfilename('fullpath'));              % .../src/geometry
libfile = fullfile(here, '..', '..', 'data', 'airfoils', name);

if isfile(libfile)
    af = load(libfile);
elseif isfile(name)
    af = load(name);
else
    error('load_airfoil:notFound', ...
          'Airfoil file "%s" not found in data/airfoils or on the path.', name);
end
end
