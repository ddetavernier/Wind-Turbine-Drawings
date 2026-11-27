###################################################################################################
# Wind Turbine Drawings - A MATLAB toolbox for 3-D figures and animations of wind energy concepts #
#                                                                                                 #
# Author: Delphine De Tavernier                                                                   #
# License: MIT, see [LICENSE](LICENSE). Copyright (c) 2017-2026 Delphine De Tavernier.            #
#                                                                                                 #
# If you use this toolbox or its figures in a publication or presentation, please cite it as:     #
# D. De Tavernier, Wind turbine drawings: a MATLAB toolbox for 3-D figures, and animations of     #
# wind energy concepts, 2026. <link or DOI>                                                       #
###################################################################################################

---------------------------------------------------------------------------------------------------

## Abstract

This toolbox draws wind energy concepts as 3-D MATLAB figures and animated
gifs.

- Turbines: horizontal-axis turbines, vertical-axis turbines (H-rotor, helical and Darrieus) and airborne kites.
- Support structures: monopiles, spars, semi-submersibles, tension-leg platforms, buoys and ships.
- Landscapes: the sea, with or without waves; a coast; flat land; rolling hills.
- Optional extras: platform motion, blade deflection, wakes and the incoming wind (shear profile and turbulence).

A figure is built from independent building blocks: landscape pieces,
turbines and the inflow. You only specify what differs from the defaults.


---------------------------------------------------------------------------------------------------

## Content

1. Getting started
2. Building a scene
3. Examples
4. Settings
   - 4.1 Landscape
   - 4.2 Turbines
   - 4.3 Floaters
   - 4.4 Inflow
   - 4.5 Plotting and gifs
5. Folder structure and extending the toolbox
6. Requirements
7. Note on the use of AI

---------------------------------------------------------------------------------------------------

## 1. Getting started

Open MATLAB in this folder and run COMBINE_ALL.m. It draws a row of
alternative wind energy concepts and saves the result in the folder output.

Every script in the folder examples can be used as a template. To see all
settings of a turbine, floater or landscape with their default values:

```matlab
addpath(genpath('src'))
show_parameters                              % list the available types
show_parameters('VAWT-H', 'tension-leg')     % a turbine on a floater
show_parameters('offshore')                  % a landscape piece
```

---------------------------------------------------------------------------------------------------

## 2. Building a scene

A scene is built in the same steps as in the scripts:

```matlab
%% 1. Scene
scene = new_scene();

%% 2. Landscape: one line per piece
scene = add_landscape(scene, 'offshore', 'x',   0, 'water_depth', 150);
scene = add_landscape(scene, 'offshore', 'x', 250, 'water_depth',  84);
scene = add_landscape(scene, 'shore',    'x', 500);

%% 3. Turbines: one line per turbine
scene = add_turbine(scene, 'HAWT',   'x',   0, 'floater', 'spar');
scene = add_turbine(scene, 'HAWT',   'x', 250, 'floater', 'monopile');
scene = add_turbine(scene, 'VAWT-H', 'x', 500);

%% 4. Inflow (optional)
scene = add_inflow(scene, 'position', [0 -300], 'turbulence', true);

%% 5. Plot and save
plot_scene(scene, 'save_png', 'output/my_figure.png');
make_gif(scene, 'output/my_animation.gif', 'mode', 'rotor');
```

**Only give what differs from the defaults.** Every setting is a
name-value pair. For example:

```matlab
scene = add_landscape(scene, 'offshore', 'x', 750, 'water_depth', 100, 'wave_height', 3);
scene = add_turbine(scene, 'HAWT', 'x', 750, 'floater', 'semi-submersible', ...
                    'tower_height', 150, 'blade_length', 100, 'n_blades', 2);
```

**Landscape and turbines are independent.** A turbine looks at the
landscape under its tower base:

---------------------------------------------------------------------------------------------------

## 3. Examples

Every script in the folder examples saves its figure in the folder output,
under the same name.

| Script | Shows |
|--------|-------|
| ex1a_hawt_front, ex1b_hawt_side, ex1c_hawt_top | spinning HAWT from three directions (gifs) |
| ex2a_floaters | semi-submersible, tension-leg platform and spar side by side |
| ex2b_floater_motion | pitching floater with transparent "ghost" positions |
| ex2c_hills | onshore turbine in green hills |
| ex3a_alternative_concepts | row of alternative concepts, as a still image and a gif |
| ex3b_floating_concepts | six concepts from deep water to land |
| ex4a_aeroelastic_rotor | bending blade, turbulent inflow and wake, monopile in waves |
| ex4b_floating_turbine_flow | moving floating turbine with waves, inflow and wake (png and gif) |
| ex5a_vawt_semisub | spinning H-rotor on a semi-submersible (gif) |
| ex5b_vawt_aspect_ratio | wide versus tall H-rotor with swept area |
| ex5c_vawt_shapes | helical H-rotor, Darrieus rotor and an H-rotor with V-struts |
| ex6a_onshore_wind_farm | wind farm with wakes on flat land |

---------------------------------------------------------------------------------------------------

## 4. Settings

How to read the tables:

- Units: lengths are in metres, angles in degrees, colours are RGB values between 0 and 1.
- Derived defaults: a default written as "= formula" (e.g. "= 0.2 × tower_height") follows other input parameters, unless you set a value yourself.
- Automatic values: [] means "automatic", as explained in the description.
- All defaults are defined in the folder src/defaults.

### 4.1 Landscape — add_landscape

```matlab
scene = add_landscape(scene, type, 'name', value, ...)
```

Each call adds one piece of landscape. Add as many pieces as you like, for
example one per turbine site.

| Type | What it is |
|------|------------|
| 'offshore' | sea with sand and soil below, optionally with waves |
| 'shore' | land in the same row as the offshore pieces (no water), e.g. the coast at the end of a row of offshore turbines |
| 'onshore' | a separate flat block of land: grass, sand and soil |
| 'hills' | a separate block with rolling green hills ('onshore' is the same with a hill height of 0) |

**Every piece**

| Setting | Default | Description |
|---------|---------|-------------|
| 'x', 'y' | 0, 0 | centre of the piece |
| 'size' | [210 210] (hills: [150 380]) | [size_x size_y], or one value for a square |

**Offshore and shore**

| Setting | offshore | shore | Description |
|---------|----------|-------|-------------|
| 'sea_level' | 20 | 20 | height of the sea surface (tower bases are at z = 0); on shore this is the ground height |
| 'water_depth' | 128 | – | depth of the sea; the seabed is at sea_level − water_depth |
| 'wave_height' | 0 | – | wave amplitude (0 = flat sea) |
| 'wave_length' | 125.7 (= 2π × 20) | – | wave length |
| 'wave_direction' | 90 | – | direction the waves travel to (90 = +y) |
| 'wave_cycles' | 2 | – | wave periods per gif loop |
| 'sea_color' | [0.533 0.729 0.863] | – | sea, drawn semi-transparent |
| 'ground_bottom' | −133 | −133 | height of the bottom of the sand layer |
| 'soil_thickness' | 4 | 4 | brown soil layer below the sand |
| 'sand_color' | [0.875 0.816 0.647] | same | sand / seabed |
| 'soil_color' | [0.573 0.373 0.212] | same | soil |

All offshore and shore pieces together form **one row** along x, joined by
sloping transitions:

- **Per piece:** 'water_depth', 'wave_height', 'ground_bottom' and 'soil_thickness' may differ per piece. They are interpolated along the row, e.g. a slope between two water depths.
- **Shared:** the row is one sea surface with one set of layers. 'sea_level', 'wave_length', 'wave_direction', 'wave_cycles' and the colours are taken from the first offshore piece, with a warning if other pieces differ.

**Onshore and hills**

| Setting | onshore | hills | Description |
|---------|---------|-------|-------------|
| 'hill_height' | 0 | 58 | height difference between the lowest and highest point |
| 'hill_wavelength' | 190 | 190 | size of the bumps |
| 'hill_seed' | 0 | 0 | 0 = the shape of the original drawing; any other integer = random bumps |
| 'ground_point' | [] | [] | [x y] where the ground is at 'ground_height'; [] = centre of the piece |
| 'ground_height' | 20 | 20 | height of the ground at 'ground_point' |
| 'layer_thickness' | [5 5 5] | [2 1 2] | thickness of [grass sand soil]; the sand is measured below the grass at the lowest point |
| 'grass_color' | [0.471 0.596 0.502] | same | grass |
| 'sand_color' | [0.875 0.816 0.647] | same | sand |
| 'soil_color' | [0.573 0.373 0.212] | same | soil |

Turbines on an onshore or hills piece stand on the ground under them, so
several turbines can share one hilly block.

### 4.2 Turbines — add_turbine

```matlab
scene = add_turbine(scene, type, 'name', value, ...)
```

| Type | What it is |
|------|------------|
| 'HAWT' | horizontal-axis wind turbine |
| 'VAWT-H' | vertical-axis H-rotor with straight blades |
| 'VAWT-helix' | H-rotor with helically twisted blades |
| 'VAWT-darrieus' | Darrieus rotor with curved blades |
| 'kite' | airborne kite on a tether |
| 'underwater-turbine' | small HAWT hanging below a ship |

#### Every turbine

**Placement**

| Setting | Default | Description |
|---------|---------|-------------|
| 'x', 'y', 'z' | 0, 0, 0 | position of the tower base |
| 'yaw' | 0 | rotation about the vertical axis; at 0 the rotor faces −y, so the wind blows along +y |
| 'tilt' | 0 | rotation about 'tilt_axis', around the tower base |
| 'tilt_axis' | [0 1 0] | axis for 'tilt'; [0 1 0] leans the tower sideways in the rotor plane |
| 'rotor_angle' | 0 | position of blade 1; also the start angle of gifs |

**Support structure**

| Setting | Default | Description |
|---------|---------|-------------|
| 'floater' | 'none' | support structure, see [4.3](#43-floaters--add_turbine-floater-) |
| 'floater_yaw' | 0 | rotation of the floater about the vertical axis |
| 'show_mooring' | true | draw mooring lines and tendons |
| 'transition_piece' | per floater | draw the lower 2/9 of the tower in the floater colour (true for monopile, spar, semi-submersible, tension-leg and buoy) |

**Platform motion.** Animated in gifs; a still image shows the amplitude.
Each value is an amplitude, [amplitude cycles] or [amplitude cycles phase],
following amplitude × cos(2π × cycles × t + phase) over one gif loop.
Rotations are about the tower base; mooring lines stay anchored to the seabed.

| Setting | Default | Description |
|---------|---------|-------------|
| 'motion_surge' | 0 | translation along y (the default wind direction) |
| 'motion_sway' | 0 | translation along x |
| 'motion_heave' | 0 | translation along z |
| 'motion_pitch' | 0 | rotation about x (the rotor tilts fore-aft) |
| 'motion_roll' | 0 | rotation about y (the tower leans sideways) |
| 'motion_yaw' | 0 | rotation about z |

**Wake.** Fading discs that drift downwind: circles for HAWTs, ellipses the
size of the rotor for VAWTs. No wake is drawn for the kite.

| Setting | Default | Description |
|---------|---------|-------------|
| 'wake' | false | show the wake |
| 'wake_radius' | [] | radius of the newest disc; [] = blade length (HAWT) or rotor radius (VAWT) |
| 'wake_start' | 20 | distance of the first disc behind the rotor |
| 'wake_length' | 375 | distance over which the discs fade out |
| 'wake_spacing' | 125 | distance between the discs |
| 'wake_expansion' | 0.2 | growth of the radius over 'wake_length' (0.2 = +20 %) |
| 'wake_alpha' | 0.2 | opacity of the newest disc |
| 'wake_cycles' | 5 | number of discs released per gif loop |
| 'wake_color' | [0 0 0] | colour of the discs |

**Appearance**

| Setting | Default | Description |
|---------|---------|-------------|
| 'turbine_color' | [1 1 1] | tower, blades and nacelle |
| 'tip_color' | [0.851 0.588 0.58] | red blade tips |
| 'floater_color' | [0.976 0.698 0.2] | floater and transition piece (yellow) |
| 'alpha' | 1 | opacity of the turbine (1 = opaque) |
| 'floater_alpha' | 1 | opacity of the floater, e.g. 0.3 for a "ghost" position |
| 'show_swept_area' | false | translucent rotor disc (HAWT) or swept volume (VAWT) |
| 'swept_area_alpha' | 0.25 | opacity of the swept area |

#### HAWT and underwater turbine

The underwater turbine is a small HAWT that hangs below a ship (negative
tower height).

| Setting | HAWT | underwater-turbine | Description |
|---------|------|--------------------|-------------|
| 'tower_radius' | 5 | 2 | tower radius |
| 'tower_height' | 128 | −28.4 | tower height = hub height |
| 'blade_length' | 80 | 32 | blade length = rotor radius |
| 'n_blades' | 3 | 3 | number of blades |
| 'airfoil' | 'NACA0018.foil' | same | blade cross-section, from data/airfoils or a file path |
| 'blade_chord_scale' | 1 | 3 | multiplies the chord of the NREL 5-MW blade shape |
| 'blade_thickness_scale' | 3 | 3 | exaggerates the airfoil thickness for visibility |
| 'rotor_overhang' | = 2.3 × tower_radius | = 7 × tower_radius | distance of the rotor plane in front of the tower |
| 'nacelle_length' | = 0.2 × tower_height | = 0.5 × tower_height | nacelle length |
| 'nacelle_width' | = 0.1 × tower_height | = 0.4 × tower_height | nacelle width |
| 'nacelle_height' | = 0.1 × tower_height | = 0.4 × tower_height | nacelle height |
| 'nose_offset' | = −nacelle_length / 4 | = 0.75 × nacelle_length | position of the spinner centre along the rotor axis |
| 'nose_length' | = nacelle_length / 2 | same | half-length of the spinner |
| 'blade_deflection' | 0 | 0 | tip deflection (+ = downwind); one value, or one per blade |
| 'blade_ghosts' | [] | [] | extra transparent blades, rows [blade_number tip_deflection] |
| 'ghost_alpha' | 0.3 | 0.3 | opacity of the ghost blades |
| 'tower_top_cap' | false | false | close the top of the tower |

#### VAWT types

The three VAWT types use the same code and only differ in their defaults.

| Setting | VAWT-H | VAWT-helix | VAWT-darrieus | Description |
|---------|--------|------------|---------------|-------------|
| 'tower_radius' | 5 | 5 | 4 | tower radius |
| 'tower_height' | 128 | 128 | 190 | tower height |
| 'rotor_radius' | 50 | 60 | 55 | radius of the blades |
| 'blade_length' | 100 | 120 | 125 | vertical length of the blades |
| 'blade_chord' | = 0.08 × rotor_radius | same | = 0.1 × rotor_radius | blade chord |
| 'n_blades' | 3 | 3 | 3 | number of blades |
| 'airfoil' | 'NACA0018.foil' | same | same | blade cross-section |
| 'blade_attachment' | 0.5 | 0.5 | 0.5 | chordwise attachment point (fraction of the chord) |
| 'blade_bottom_height' | = tower_height − 2/3 × blade_length + 2.5 | same | = tower_height − 2/3 × blade_length − 40 | height of the lower blade end |
| 'blade_shape' | 'straight' | 'straight' | 'darrieus' | 'straight', 'darrieus' or your own profile: an N×2 matrix [h r] of height / blade_length and radius / rotor_radius (both 0 to 1) |
| 'helix_angle' | 0 | 60 | 0 | twist of each blade from bottom to top |
| 'hub_radius' | = 1.2 × tower_radius | same | same | radius of the hubs |
| 'hub_sides' | = 4 × n_blades | same | same | the hubs are rounded polygons with this many sides |
| 'hub_levels' | [0 1/3] | [0 1/3] | [0.02 0.97] | hub positions below the tower top, as a fraction of the blade length; repeat a value for two strut sets on one hub (V-struts) |
| 'show_struts' | true | true | false | one set of struts per hub |
| 'strut_airfoil' | 'NACA0050.foil' | same | same | strut cross-section |
| 'strut_chord' | = 0.7 × blade_chord | same | same | strut chord |
| 'strut_angle' | 0 | 0 | 0 | strut inclination; the first set rises, the next ones fall (a negative value reverses this) |
| 'tower_top_cap' | false | false | false | close the top of the tower |

#### Kite

The "tower" is the short mast on the buoy that holds the tether.

| Setting | kite | Description |
|---------|------|-------------|
| 'tower_radius' | 10 | mast radius |
| 'tower_height' | 40 | mast height (the tether starts here) |
| 'tower_top_cap' | true | close the top of the mast |
| 'wing_size' | 50 | wing half-span = 1.2 × wing_size; arch height = wing_size |
| 'wing_altitude' | 390 | height of the wing above the tower base |
| 'wing_offset' | 40 | horizontal (y) offset of the wing from the mast |

### 4.3 Floaters — add_turbine(..., 'floater', ...)

Most floater sizes are derived from the tower, so a floater scales with the
turbine on it. Mooring lines, tendons and the monopile end on the seabed of
the landscape under the turbine.

| Floater | Setting | Default | Description |
|---------|---------|---------|-------------|
| 'none' | – | – | no support structure |
| 'monopile' | 'floater_radius' | = tower_radius | radius of the yellow section |
| | 'floater_draft' | = 0.25 × tower_height | length of the yellow section below the tower; the grey pile continues to the seabed |
| 'spar' | 'floater_radius' | = tower_radius | column radius |
| | 'floater_draft' | = 0.25 × tower_height | column depth |
| | 'floater_ballast_radius' | = 1.7 × floater_radius | radius of the wider ballast section |
| | 'mooring_spread' | 50 | horizontal reach of each mooring line |
| 'semi-submersible' | 'floater_radius' | 10 | column radius |
| | 'floater_height' | 30 | column height |
| | 'floater_column_distance' | 50 | distance from the centre to each column |
| | 'floater_n_columns' | 3 | number of columns (one mooring line each) |
| | 'floater_brace_radius' | 1.6 | radius of the braces |
| | 'mooring_spread' | 50 | horizontal reach of each mooring line |
| 'tension-leg' | 'floater_radius' | = tower_radius | central column radius |
| | 'floater_draft' | = 0.1 × tower_height | column depth |
| | 'floater_leg_length' | = 10 × tower_radius | length of the three legs (tendons at their ends) |
| 'buoy' | 'floater_radius' | = 5.5 × tower_radius | disc radius |
| | 'floater_height' | = 0.65 × tower_height | disc height |
| | 'floater_top' | = 25 + 0.1 × floater_height | height of the top of the disc |
| | 'mooring_spread' | 50 | horizontal reach of each mooring line |
| 'ship' | 'floater_length' | = 0.8 × tower_height | half-length of the side hulls (the centre hull is 1.2 times longer) |
| | 'floater_width' | = 1.8 × floater_length | distance between the side hulls |
| | 'floater_height' | = 0.15 × floater_length | hull height |

### 4.4 Inflow — add_inflow

```matlab
scene = add_inflow(scene, 'name', value, ...)
```

Draws the incoming wind: a panel shaped like the wind profile, arrows, and
optionally turbulence that drifts downwind in gifs.

| Setting | Default | Description |
|---------|---------|-------------|
| 'position' | [0 0] | [x y] of the foot of the panel (centre) |
| 'direction' | 90 | direction the wind blows to (90 = +y) |
| 'width' | 400 | width of the panel |
| 'ground_height' | 20 | height of the ground / sea surface below the panel, where the wind speed is zero |
| 'z_range' | [] | [bottom top] of the panel; [] = 15 m to 235 m above 'ground_height' |
| 'profile' | 'log' | 'log', 'power' or 'uniform' |
| 'roughness' | 15 | roughness length of the log profile |
| 'shear_exponent' | 0.14 | exponent of the power profile |
| 'arrow_length' | 110 | drawn length of the wind at the top of the panel |
| 'n_arrows' | [4 5] | number of arrows [across up] |
| 'panel_alpha' | 0.1 | opacity of the panel |
| 'color' | [0 0 0] | colour of the panel, outline and arrows |
| 'turbulence' | false | show turbulent structures |
| 'turbulence_start' | 30 | distance of the turbulent region downwind of the panel |
| 'turbulence_length' | 300 | length of the turbulent region |
| 'turbulence_z' | [50 290] | [bottom top] heights of the turbulent region |
| 'turbulence_level' | 0.44 | iso-level from 0 to 1 (lower = more structures) |
| 'turbulence_alpha' | 0.03 | opacity of the structures |
| 'turbulence_cycles' | 1 | times the field passes per gif loop |
| 'turbulence_seed' | 1 | random seed (the same seed gives the same picture) |

### 4.5 Plotting and gifs — plot_scene and make_gif

```matlab
plot_scene(scene, 'name', value, ...)
make_gif(scene, file, 'name', value, ...)
```

**plot_scene**

| Setting | Default | Description |
|---------|---------|-------------|
| 'view' | [−50 9] | camera [azimuth elevation] |
| 'light_angle' | [−45 30] | light [azimuth elevation] |
| 'xlim', 'ylim', 'zlim' | [] | axis limits; [] = automatic |
| 'position' | [85 118 1345 900] | figure position and size in pixels; the size also sets the size of saved images (at 96 pixels per inch), on any screen |
| 'visible' | 'on' | 'off' draws without showing a window |
| 'save_png' | '' | file name to save a PNG to |
| 'resolution' | 300 | PNG resolution in dpi |
| 'figure' | [] | existing figure to draw into (it is cleared first) |
| 'time' | 0 | animation phase from 0 to 1: rotor angle, platform motion, waves, wakes and turbulence |
| 'camera_view_angle' | [] | fixed camera zoom; [] = automatic |

**make_gif** accepts all plot_scene settings, plus:

| Setting | Default | Description |
|---------|---------|-------------|
| 'mode' | 'rotor' | 'rotor' = everything moves through one loop; 'orbit' = the camera flies around; 'both' |
| 'n_frames' | 36 | number of frames |
| 'delay' | 1/15 | time between frames in seconds |
| 'resolution' | 100 | frame resolution in dpi |

Rotors (one revolution), waves, platform motion, wakes and turbulence all
complete whole cycles per loop, so gifs loop seamlessly. The axis limits are
the same in every frame, so the picture stays still.

---------------------------------------------------------------------------------------------------

## 5. Folder structure and extending the toolbox

```
COMBINE_ALL.m            main script: compose your scene here
LICENSE                  MIT license
examples/                one script per example figure (ex1a_... to ex6a_...)
src/
  scene/                 new_scene, add_landscape, add_turbine, plot_scene,
                         make_gif, show_parameters
  defaults/              all default dimensions and colours
  turbines/              build_hawt, build_vawt, build_kite, build_turbine
  floaters/              one file per support structure, and mooring_lines
  landscape/             sea row (with waves), onshore / hills blocks,
                         landscape_at (what lies under a turbine)
  motion/                platform motion
  flow/                  add_inflow, inflow panel and turbulence, wakes
  geometry/              small helpers: parts, rotations, cylinders, arrows,
                         rounded polygons, airfoils
data/airfoils/           airfoil coordinate files
output/                  the figures and gifs made by the examples
legacy/                  the original scripts, kept for reference only
```

**How it works.** Every builder returns a list of *parts*: plain geometry
such as surfaces, flat caps and lines, each with a colour and material. A
turbine is built around its own tower base and then rotated and moved into
place. Only plot_scene turns the parts into graphics.

**Adding a new turbine type or floater:**

1. Add its default dimensions to turbine_defaults.m or floater_defaults.m, and its name to turbine_types.m or floater_types.m.
2. Write a build_*name*.m or floater_*name*.m that returns parts. Use the helpers make_part, cylinder_parts, tube_part, arrow_parts, rounded_polygon and mooring_lines.
3. Add one line to the switch in build_turbine.m or build_floater.m.

---------------------------------------------------------------------------------------------------

## 6. Requirements

MATLAB R2017b or newer. No additional toolboxes are needed.

---------------------------------------------------------------------------------------------------

## 7. Note on the use of AI

The drawing code and the figures in this toolbox were developed manually by
the author. An AI assistant (Claude, Anthropic) was used only to clean up and
restructure the existing code into a more modular toolbox, and to help write its
documentation. The design of the turbines, floaters and landscapes, and the
resulting drawings, are the author's own work.
