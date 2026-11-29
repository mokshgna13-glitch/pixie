# CAD files

- `hydration_case_editable_source.scad` — editable OpenSCAD source, preserving the original 90 × 90 × 42 mm base and lid geometry.
- `hydration_case_base.stl` — base.
- `hydration_case_lid.stl` — lid.
- `hydration_case_assembly_preview.stl` — base and lid positioned together as an assembly preview.

The assembly preview contains the two enclosure parts only. It does **not** model the electronics, load cell, strap, battery, display, or wiring. A STEP (`.step`/`.stp`) export is not included; the source is editable OpenSCAD (`.scad`), not a STEP solid model.

To export individual parts with OpenSCAD:
- Base: set `part="base"`
- Lid: set `part="lid"`
- Assembly preview: set `part="assembly"`
