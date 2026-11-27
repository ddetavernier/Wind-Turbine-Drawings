function R = rotation_matrix(axis, angle_deg)
%ROTATION_MATRIX  Right-handed rotation about an axis through the origin.
%
%   R = rotation_matrix(axis, angle_deg)
%
%   axis       3-element direction vector, e.g. [0 0 1] for a rotation about
%              the vertical (yaw). It does not need to be normalised.
%   angle_deg  rotation angle in degrees (positive = counter-clockwise when
%              looking from the tip of the axis towards the origin)
%
%   Uses Rodrigues' rotation formula. Apply to points as  p_new = R * p.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

u = axis(:) / norm(axis);
c = cosd(angle_deg);
s = sind(angle_deg);
K = [   0   -u(3)  u(2);
      u(3)    0   -u(1);
     -u(2)  u(1)    0  ];

R = c * eye(3) + s * K + (1 - c) * (u * u.');
end
