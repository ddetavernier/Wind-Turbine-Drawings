function draw_landscape(ax, scene, time)
%DRAW_LANDSCAPE  Draw all landscape pieces of a scene (see ADD_LANDSCAPE).
%
%   draw_landscape(ax, scene, time)
%
%   Offshore and shore pieces are drawn as one row along x (see
%   ROW_PROFILE), with these layers from top to bottom:
%     sea   from the seabed up to the sea level (semi-transparent,
%           optionally with waves)
%     sand  from ground_bottom up to the seabed
%     soil  a layer of soil_thickness below the sand
%   Onshore and hills pieces are separate blocks (see HILL_PARTS).
%
%   time   animation phase in [0 1) - moves the waves.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 3, time = 0; end
parts = no_parts();

% --- Onshore and hills blocks ---------------------------------------------------
for k = 1:numel(scene.landscapes)
    q = scene.landscapes{k};
    if any(strcmp(q.type, {'onshore', 'hills'}))
        parts = [parts, hill_parts(q)]; %#ok<AGROW>
    end
end

% --- Row of offshore and shore pieces ---------------------------------------------
row = row_profile(scene);
if ~isempty(row)
    parts = [parts, row_parts(row, time)];
end

draw_parts(ax, parts);
end


function parts = row_parts(row, time)
% Sea, sand and soil of the row, sampled along x (and y when there are waves).
waves = any(row.wave > 0);
if waves
    ds = row.wave_length / 12;                 % resolution of the wavy surface
    xs = refine(row.x, ds);
    ny = max(2, ceil(max(row.y_hi - row.y_lo) / ds) + 1);
else
    xs = row.x;                                % flat: piece corners are enough
    ny = 2;
end
along = @(v) interp1(row.x, v, xs);           % value along the row

d      = along(row.depth);
amp    = along(row.wave);
bottom = repmat(along(row.bottom), 1, ny);
soil   = bottom - repmat(along(row.soil), 1, ny);
lo = along(row.y_lo);
hi = along(row.y_hi);

X = repmat(xs, 1, ny);
Y = lo + (hi - lo) .* linspace(0, 1, ny);

seabed = row.sea_level - d;                    % (nx x 1) sand top
z_sea  = repmat(row.sea_level + 0.01, size(X));
if waves
    k = 2 * pi / row.wave_length;
    s = X * cosd(row.wave_direction) + Y * sind(row.wave_direction);
    wave  = amp .* sin(k * s - 2*pi * row.wave_cycles * time);
    z_sea = z_sea + wave .* min(1, d / 10);   % no waves on land
    z_sea = max(z_sea, seabed + 0.01);
end

nature = {'Lighting', 'nature'};
parts = [slab(X, Y, repmat(seabed + 0.01, 1, ny), z_sea, row.sea_color, 'Alpha', 0.5, nature{:}), ...
         slab(X, Y, bottom, repmat(seabed, 1, ny),        row.sand_color, nature{:}), ...
         slab(X, Y, soil, bottom,                         row.soil_color, nature{:})];
end


function parts = slab(X, Y, z_bottom, z_top, color, varargin)
% Closed layer between two surfaces: top, bottom, front/back walls, end caps.
r    = @(a) a(:).';
wall = @(i, j) make_part('surf', [r(X(i,j)); r(X(i,j))], [r(Y(i,j)); r(Y(i,j))], ...
                         [r(z_bottom(i,j)); r(z_top(i,j))], color, varargin{:});
parts = [make_part('surf', X, Y, z_top,    color, varargin{:}), ...
         make_part('surf', X, Y, z_bottom, color, varargin{:}), ...
         wall(':', 1), wall(':', size(X,2)), ...            % front and back
         wall(1, ':'), wall(size(X,1), ':')];               % left and right end
end


function xs = refine(cx, ds)
% Insert points between the breakpoints CX so that the spacing is <= DS.
xs = cx(1);
for k = 2:numel(cx)
    n  = max(1, ceil((cx(k) - cx(k-1)) / ds));
    xs = [xs; cx(k-1) + (1:n).' * (cx(k) - cx(k-1)) / n]; %#ok<AGROW>
end
end
