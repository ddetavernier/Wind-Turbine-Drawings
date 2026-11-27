function draw_parts(ax, parts)
%DRAW_PARTS  Render a set of parts (see MAKE_PART) into an axes.
%
%   draw_parts(ax, parts)

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

for k = 1:numel(parts)
    p = parts(k);
    switch p.kind
        case 'surf'
            h = surf(ax, p.x, p.y, p.z, 'FaceColor', p.color, 'EdgeColor', p.edge, ...
                     'FaceAlpha', p.alpha, 'EdgeAlpha', p.edgealpha);
        case 'fill'
            h = fill3(ax, p.x, p.y, p.z, p.color, 'EdgeColor', p.edge, ...
                      'FaceAlpha', p.alpha, 'EdgeAlpha', p.edgealpha);
        case 'patch'
            h = patch(ax, 'Vertices', [p.x(:), p.y(:), p.z(:)], 'Faces', p.faces, ...
                      'FaceColor', p.color, 'EdgeColor', p.edge, ...
                      'FaceAlpha', p.alpha, 'EdgeAlpha', p.edgealpha);
        case 'line'
            plot3(ax, p.x, p.y, p.z, 'Color', p.color, 'LineWidth', p.linewidth);
            continue
        otherwise
            error('draw_parts:badKind', 'Unknown part kind "%s".', p.kind);
    end
    apply_material(h, p.lighting);
end
end


function apply_material(h, mode)
% Material presets: [ambient, diffuse, specular] reflectance.
switch mode
    case 'default'
        return
    case 'steel'
        s = [0.8, 0.5, 0.9];    % shiny painted steel (floaters, transition piece)
    case 'nature'
        s = [0.9, 0.2, 0.0];    % matte (sea, sand, soil, grass)
    otherwise
        error('draw_parts:badLighting', 'Unknown lighting mode "%s".', mode);
end
set(h, 'AmbientStrength', s(1), 'DiffuseStrength', s(2), ...
       'SpecularStrength', s(3), 'BackFaceLighting', 'reverselit');
end
