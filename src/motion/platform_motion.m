function [R, t] = platform_motion(p, time)
%PLATFORM_MOTION  Rigid-body motion of a turbine + floater at a given time.
%
%   [R, t] = platform_motion(p, time)
%
%   The six motion parameters of ADD_TURBINE each take
%       amplitude                      (one oscillation per animation loop)
%       [amplitude cycles]             (CYCLES oscillations per loop)
%       [amplitude cycles phase_deg]
%   and follow  amplitude * cos(2*pi*cycles*time + phase).
%
%     motion_sway   translation along x  [m]
%     motion_surge  translation along y  [m]   (y = default wind direction)
%     motion_heave  translation along z  [m]
%     motion_pitch  rotation about x     [deg] (rotor tilts fore-aft)
%     motion_roll   rotation about y     [deg] (tower leans sideways)
%     motion_yaw    rotation about z     [deg]
%
%   Rotations are about the tower base, applied pitch -> roll -> yaw.
%   A point moves as  p_new = R * p + t.
%
%   time   animation phase in [0 1); a still image uses time = 0.

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

pitch = oscillation(p.motion_pitch, time);
roll  = oscillation(p.motion_roll,  time);
yaw   = oscillation(p.motion_yaw,   time);

R = rotation_matrix([0 0 1], yaw) * rotation_matrix([0 1 0], roll) ...
    * rotation_matrix([1 0 0], pitch);
t = [oscillation(p.motion_sway,  time), ...
     oscillation(p.motion_surge, time), ...
     oscillation(p.motion_heave, time)];
end


function v = oscillation(spec, time)
% spec = amplitude | [amplitude cycles] | [amplitude cycles phase_deg]
cycles = 1;  phase = 0;
if numel(spec) >= 2, cycles = spec(2); end
if numel(spec) >= 3, phase  = spec(3); end
v = spec(1) * cos(2*pi*cycles*time + deg2rad(phase));
end
