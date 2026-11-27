function d = landscape_defaults(type)
%LANDSCAPE_DEFAULTS  Default settings of each landscape type (ADD_LANDSCAPE).
%
%   d = landscape_defaults(type)
%
%   'offshore'  sea with sand and soil below it, optionally with waves
%   'shore'     land in the same row as the offshore pieces (no water),
%               e.g. the coast at the end of a row of offshore turbines
%   'onshore'   flat land block: grass, sand and soil
%   'hills'     land block with rolling green hills
%
%   All offshore and shore pieces form ONE row along x: they are sorted by
%   x and joined by sloping transitions. Along the row water_depth,
%   wave_height, ground_bottom and soil_thickness are interpolated between
%   the pieces. The row is one sea surface and one set of layers, so
%   sea_level, wave_length, wave_direction, wave_cycles and the colours are
%   taken from the first offshore piece (with a warning if others differ).
%
%   Onshore and hills pieces are separate blocks. 'onshore' is the hills
%   block with hill_height = 0.
%
%   Lengths in metres, angles in degrees, colours RGB in [0 1].

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

pal = wt_palette();

% --- Every landscape piece -----------------------------------------------------
d.x    = 0;                        % centre of the piece
d.y    = 0;
d.size = [210 210];                % [size_x size_y] (a scalar = square)

switch type
    case {'offshore', 'shore'}
        d.sea_level      = 20;            % z of the sea surface (tower bases are at z = 0)
        if strcmp(type, 'offshore')
            d.water_depth    = 128;       % depth of the sea
            d.wave_height    = 0;         % wave amplitude (0 = flat sea)
            d.wave_length    = 2 * pi * 20;
            d.wave_direction = 90;        % direction the waves travel to (90 = +y)
            d.wave_cycles    = 2;         % wave periods per gif loop
            d.sea_color      = pal.sea;   % drawn semi-transparent
        end
        d.ground_bottom  = -133;          % z of the bottom of the sand layer
        d.soil_thickness = 4;             % brown soil layer below the sand
        d.sand_color     = pal.sand;
        d.soil_color     = pal.soil;

    case {'onshore', 'hills'}
        if strcmp(type, 'hills')
            d.size        = [150 380];
            d.hill_height = 58;           % height difference lowest - highest point
            d.layer_thickness = [2 1 2];  % grass, sand, soil
        else
            d.hill_height = 0;            % flat
            d.layer_thickness = [5 5 5];
        end
        d.hill_wavelength = 190;          % size of the bumps
        d.hill_seed       = 0;            % 0 = original shape, other = random bumps
        d.ground_point    = [];           % [x y] where the ground is at ground_height
                                          %   ([] = centre of the piece)
        d.ground_height   = 20;           % z of the ground at ground_point
        d.grass_color     = pal.grass;
        d.sand_color      = pal.sand;
        d.soil_color      = pal.soil;

    otherwise
        error('landscape_defaults:unknownType', ...
              'Unknown landscape "%s". Valid: offshore, shore, onshore, hills.', type);
end
end
