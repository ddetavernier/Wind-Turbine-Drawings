function parts = apply_motion(parts, R, t)
%APPLY_MOTION  Move parts with the platform; mooring lines stay anchored.
%
%   parts = apply_motion(parts, R, t)
%
%   All parts are moved rigidly (p_new = R*p + t), except parts tagged
%   'mooring': their first point (the anchor on the seabed) stays fixed and
%   the motion is faded in towards the last point (the fairlead).

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

for k = 1:numel(parts)
    q  = parts(k);
    P  = [q.x(:), q.y(:), q.z(:)];
    Pm = P * R.' + t(:).';
    if strcmp(q.tag, 'mooring')
        w  = linspace(0, 1, size(P, 1)).';    % 0 at the anchor, 1 at the fairlead
        Pm = P + w .* (Pm - P);
    end
    sz = size(q.x);
    parts(k).x = reshape(Pm(:,1), sz);
    parts(k).y = reshape(Pm(:,2), sz);
    parts(k).z = reshape(Pm(:,3), sz);
end
end
