# Collections of 3d printable objects

Files created with OpenSCAD and most are available on thingiverse: https://www.thingiverse.com/TooAngel

## Fonts

Some models use the `Deftone Stylus` font from Ray Larabie (http://typodermicfonts.com/deftone-stylus-upgrade/)

## Libraries

 - Threads: http://dkprojects.net/openscad-threads/
 - duplo-marbelrun-lib and duplo-block-lib are from https://www.thingiverse.com/thing:159219
 - duplo-block-lib derived from http://www.thingiverse.com/thing:1778

## Printing

Printer: Creality Ender-3, 0.4 mm nozzle, PLA.

Design for printing without supports (check overhangs and bridges layer by layer). PLA is stiff: no springy parts; it is not dishwasher-safe.

Render and preview:

```sh
openscad -o x.stl x.scad
openscad -o x.png --imgsize=600,600 x.scad
```

Slice without the Cura GUI: extract the Cura AppImage once (`./UltiMaker-Cura-*.AppImage --appimage-extract`), then

```sh
python3 slicing/cura_slice.py x.stl x.gcode squashfs-root key=value…
```

`cura_resolve.py` resolves Cura's setting formulas for the Ender-3 plus your overrides. Mesh coordinates are relative to the bed centre; do not pre-translate. The engine log is written to `x.gcode.log`.

Settings that worked (PLA). Always: `support_enable=false material_print_temperature=200 material_print_temperature_layer_0=205 material_bed_temperature=60 speed_print=40`, plus

- small functional part (`household/fridge_drain_cover.scad`): `layer_height=0.16 layer_height_0=0.2 infill_sparse_density=100 adhesion_type=brim brim_width=5 cool_min_layer_time=10 bridge_settings_enabled=true`
- flat part, visible side down (wheel center cap): `layer_height=0.2 infill_sparse_density=30 adhesion_type=skirt`
