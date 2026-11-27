function part = tube_part(p1, p2, radius, color, varargin)
%TUBE_PART  Open cylinder (brace, rod) between two 3-D points.
%
%   part = tube_part(p1, p2, radius, color, ...)
%
%   p1, p2   [x y z] end points of the tube axis
%   radius   tube radius [m]
%   ...      extra options passed to MAKE_PART

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

n_theta = 100;
theta   = linspace(0, 2*pi, n_theta);

p1 = p1(:).';  p2 = p2(:).';
d  = p2 - p1;
L  = norm(d);

% Tube along +z of length L, then rotate +z onto d.
x = radius * repmat(cos(theta), 2, 1);
y = radius * repmat(sin(theta), 2, 1);
z = repmat([0; L], 1, n_theta);

u    = d / L;
axis = cross([0 0 1], u);
if norm(axis) < 1e-12                  % already (anti-)parallel to z
    R = diag([1, 1, sign(u(3))]);
else
    R = rotation_matrix(axis, acosd(max(-1, min(1, u(3)))));
end

part = transform_parts(make_part('surf', x, y, z, color, varargin{:}), R, p1);
end
