function row = row_profile(scene, quiet)
%ROW_PROFILE  The row of offshore and shore pieces, as a profile along x.
%
%   row = row_profile(scene)
%   row = row_profile(scene, true)    without warnings
%
%   All offshore and shore pieces are sorted by x. Each piece contributes
%   its two edges (at 99 % of its size, so neighbouring pieces are joined by
%   a short transition); between the edges values are linear. Returns []
%   when the scene has no offshore or shore pieces, otherwise a struct with
%
%   per edge (column vectors, sorted by x)
%     x            edge positions
%     y_lo, y_hi   extent of the row in y
%     depth        water depth (0 for shore)
%     wave         wave amplitude (0 for shore)
%     bottom       z of the bottom of the sand
%     soil         soil thickness
%   shared by the whole row (from the first offshore piece, or the first
%   shore piece when there is no sea)
%     sea_level, wave_length, wave_direction, wave_cycles,
%     sea_color, sand_color, soil_color

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 2, quiet = false; end
row = [];
pieces = {};
for k = 1:numel(scene.landscapes)
    if any(strcmp(scene.landscapes{k}.type, {'offshore', 'shore'}))
        pieces{end+1} = scene.landscapes{k}; %#ok<AGROW>
    end
end
if isempty(pieces), return; end

% --- Settings shared by the whole row -------------------------------------------
pal = wt_palette();
shared = struct('sea_level', 20, 'wave_length', 2*pi*20, 'wave_direction', 90, ...
                'wave_cycles', 2, 'sea_color', pal.sea, ...
                'sand_color', pal.sand, 'soil_color', pal.soil);
names = fieldnames(shared);
is_sea = cellfun(@(q) strcmp(q.type, 'offshore'), pieces);
first  = pieces{find([is_sea, true], 1)};          % first offshore, else first shore
for n = names.'
    if isfield(first, n{1}), shared.(n{1}) = first.(n{1}); end
end
differ = {};
for k = 1:numel(pieces)
    for n = names.'
        if isfield(pieces{k}, n{1}) && ~isequal(pieces{k}.(n{1}), shared.(n{1}))
            differ{end+1} = n{1}; %#ok<AGROW>
        end
    end
end
if ~isempty(differ) && ~quiet
    warning('row_profile:shared', ['Offshore/shore pieces differ in %s; the row ' ...
            'uses the values of the first offshore piece.'], strjoin(unique(differ), ', '));
end

% --- Per-piece values, sorted along x ---------------------------------------------
n = numel(pieces);
v = zeros(n, 8);                % x y size_x size_y depth wave bottom soil
for k = 1:n
    q = pieces{k};
    depth = 0;  wave = 0;
    if strcmp(q.type, 'offshore'), depth = q.water_depth;  wave = q.wave_height; end
    v(k,:) = [q.x, q.y, q.size, depth, wave, q.ground_bottom, q.soil_thickness];
end
v = sortrows(v, [1 2]);

hx = 0.99 * v(:,3) / 2;
hy = 0.99 * v(:,4) / 2;
edges = @(c) reshape([c, c].', [], 1);              % one value per piece edge

row        = shared;
row.x      = reshape([v(:,1) - hx, v(:,1) + hx].', [], 1);
row.y_lo   = edges(v(:,2) - hy);
row.y_hi   = edges(v(:,2) + hy);
row.depth  = edges(v(:,5));
row.wave   = edges(v(:,6));
row.bottom = edges(v(:,7));
row.soil   = edges(v(:,8));
for k = 2:numel(row.x)                              % overlapping pieces: keep x increasing
    row.x(k) = max(row.x(k), row.x(k-1) + 1e-3);
end

if any(row.sea_level - row.depth < row.bottom) && ~quiet
    warning('row_profile:tooDeep', ...
        'Water depth exceeds the ground layer; decrease ''ground_bottom''.');
end
end
