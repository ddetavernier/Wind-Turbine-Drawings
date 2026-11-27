function parts = inflow_parts(scene, time, with_turbulence)
%INFLOW_PARTS  Geometry of the inflow defined by ADD_INFLOW.
%
%   parts = inflow_parts(scene, time)
%   parts = inflow_parts(scene, time, false)   without the turbulence cloud
%
%   Built in a local frame with the wind along +y and the panel foot at the
%   origin, then turned to 'direction' and moved to 'position'.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

parts = no_parts();
in = scene.inflow;
if isempty(in), return; end
if nargin < 2, time = 0; end
if nargin < 3, with_turbulence = true; end

w  = in.width;
zr = in.z_range;
c  = in.color;

% --- Wind profile u(z) as a drawn length along +y -----------------------------
z = linspace(zr(1), zr(2), 20).';
u = wind_profile(in, z);

% Panel: side at -x, foot plane, side at +x and the curved profile sheet.
n  = 20;
xs = linspace(w/2, -w/2, n);
px = repmat([-w/2, -w/2, w/2, xs], numel(z), 1);
py = [u, 0*z, 0*z, repmat(u, 1, n)];
pz = repmat(z, 1, 3 + n);

parts = [make_part('surf', px, py, pz, c, 'Alpha', in.panel_alpha), ...
         make_part('line', px(:,1),   py(:,1),   pz(:,1),   c), ...   % outline -x
         make_part('line', px(:,4),   py(:,4),   pz(:,4),   c), ...   % outline +x
         make_part('line', px(end,:), py(end,:), pz(end,:), c)];      % top edge

% Arrows on a grid in the foot plane.
margin = 20 / 220 * (zr(2) - zr(1));
[ax_, az_] = meshgrid(linspace(-0.45*w, 0.45*w, in.n_arrows(1)), ...
                      linspace(zr(1) + margin, zr(2) - margin, in.n_arrows(2)));
ua = wind_profile(in, az_(:));
for k = 1:numel(ax_)
    parts = [parts, arrow_parts([ax_(k), 0, az_(k)], [ax_(k), ua(k), az_(k)], c, 0.7, 3)]; %#ok<AGROW>
end

% --- Turbulence: iso-surface of a random field scrolling downwind ------------
if in.turbulence && with_turbulence
    nyf    = size(in.field, 1) / 2;
    offset = mod(round(time * in.turbulence_cycles * nyf), nyf);
    V  = in.field(offset + (1:nyf), :, :);
    gx = linspace(-w/2, w/2, size(V, 2));
    gy = linspace(in.turbulence_start + in.turbulence_length, in.turbulence_start, nyf);
    gz = linspace(in.turbulence_z(1), in.turbulence_z(2), size(V, 3));
    fv = isosurface(gx, gy, gz, V, in.turbulence_level);
    if ~isempty(fv.vertices)
        parts(end+1) = make_part('patch', fv.vertices(:,1), fv.vertices(:,2), ...
                                 fv.vertices(:,3), c, 'Faces', fv.faces, ...
                                 'Alpha', in.turbulence_alpha);
    end
end

% --- Place in the scene ----------------------------------------------------------
parts = transform_parts(parts, rotation_matrix([0 0 1], in.direction - 90), ...
                        [in.position(1), in.position(2), 0]);
end


function u = wind_profile(in, z)
% Drawn wind length at heights z; equals in.arrow_length at the top.
h     = max(z - in.ground_height, eps);
h_top = in.z_range(2) - in.ground_height;
switch in.profile
    case 'log'
        u = max(log(h / in.roughness), 0) / log(h_top / in.roughness);
    case 'power'
        u = (h / h_top) .^ in.shear_exponent;
    case 'uniform'
        u = ones(size(h));
end
u = in.arrow_length * u;
end
