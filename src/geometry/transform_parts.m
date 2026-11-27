function parts = transform_parts(parts, R, t)
%TRANSFORM_PARTS  Rotate and then translate a set of parts.
%
%   parts = transform_parts(parts, R, t)
%
%   R  3x3 rotation matrix (see ROTATION_MATRIX), applied about the origin
%   t  1x3 translation [dx dy dz], applied after the rotation
%
%   Each new point is  p_new = R * p + t.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

if nargin < 3, t = [0 0 0]; end

for k = 1:numel(parts)
    sz = size(parts(k).x);
    P  = [parts(k).x(:), parts(k).y(:), parts(k).z(:)] * R.' + t(:).';
    parts(k).x = reshape(P(:,1), sz);
    parts(k).y = reshape(P(:,2), sz);
    parts(k).z = reshape(P(:,3), sz);
end
end
