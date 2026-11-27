function c = wt_palette()
%WT_PALETTE  The colours used throughout the drawings (RGB, 0..1).
%
%   Change a colour here to change it everywhere, or override the per-turbine
%   colours with add_turbine(..., 'turbine_color', ..., 'floater_color', ...).

% Wind turbine drawings toolbox
% Author:    Delphine De Tavernier
% Copyright (c) 2017-2026 Delphine De Tavernier
% Licensed under the MIT License - see LICENSE in the toolbox folder.

c.white     = [255 255 255] / 255;   % tower, blades, nacelle
c.tip       = [217 150 148] / 255;   % red blade tips / bands
c.steel     = [249 178  51] / 255;   % yellow floater & transition piece
c.pile      = [128 128 128] / 255;   % grey monopile below the transition piece
c.container = [189 112  82] / 255;   % containers on the ship
c.panel     = [128 128 128] / 255;   % ship deck panels
c.panelgrid = [204 204 204] / 255;   % grid lines on the deck panels
c.line      = [  0   0   0] / 255;   % mooring lines, tethers
c.sea       = [136 186 220] / 255;   % sea (drawn semi-transparent)
c.sand      = [223 208 165] / 255;   % seabed / onshore ground
c.soil      = [146  95  54] / 255;   % thin soil layer at the bottom
c.grass     = [120 152 128] / 255;   % hills landscape
c.flow      = [  0   0   0] / 255;   % inflow panel, arrows, turbulence, wakes
c.swept     = [200 200 200] / 255;   % swept-area disc / cylinder (translucent)
end
