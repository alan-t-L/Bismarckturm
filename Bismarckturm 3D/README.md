# Bismarckturm 3D - STL model generator

Builds the Bismarckturm as 3D-print-ready STL files from a parametric Python model.

## Files

| File | Purpose |
|---|---|
| `build_bismarckturm_model_scaled.ps1` | PowerShell wrapper: checks Python packages, runs the model script |
| `bismarckturm_model_v4_scaled.py` | The model (signed-distance field sampled on a grid, polygonised with marching cubes) |
| `setup_and_run.ps1` | Setup and run helper |
| `build_model_sets.ps1` | Builds a defined set of Birdfeeder and Tealight models at several scales and moves each model's four STLs into its own folder under `model_sets` |
| [`Bismarckturm_3D_Model_Generator_Scripts_User_Guide.md`](Bismarckturm_3D_Model_Generator_Scripts_User_Guide.md) | User guide |

## Quick start

```powershell
# 300 mm tall Birdfeeder, open mode
.\build_bismarckturm_model_scaled.ps1 -Birdfeeder -Scale 0.3 -Open

# 500 mm tall Birdfeeder
.\build_bismarckturm_model_scaled.ps1 -Birdfeeder -Scale 0.5 -Open
```

The Tealight variant is built with its own switch (see the user guide). The script first checks numpy, scipy and scikit-image, then builds parts 1, 2, 3 and the assembly.

## Output

STL files are written to `scaled_output` next to the script. File names contain the variant, scale and mode, for example:

```text
00_full_bismarckturm_assembly_birdfeeder_scale300mm_open.stl
01_base_and_hopper_birdfeeder_scale300mm_open.stl
02_hollow_tower_shaft_birdfeeder_scale300mm_open.stl
03_lift_off_crown_lid_birdfeeder_scale300mm_open.stl
```

Every scale you build stays in the folder side by side. A run takes about 2-3 minutes and needs a few GB of free memory. Each section is checked to be watertight with exactly one shell.

## Using the STLs for laser-cut parts

The section STLs (parts 1, 2 and 3) are the input for the 2D laser-cutting workflow in `..\Bismarckturm 2D`. The base, tower and crown STLs passed to the 2D generator must come from the same model scale. The 2D generator's optional `-Scale` parameter is an additional multiplier and should normally be left at its default of 1.0.

The **Bismarckturm UI Application** finds matching STL sets and builds the full-path command for the 2D generator. See the UI folder's README for details.

## Notes

- Joint clearance is proportional (0.35 mm x scale).
- The BISMARCK lettering relief is fixed at 2.0 mm. Below about scale 0.32 the letter strokes are narrower than 1.2 mm, which a 0.4 mm nozzle may not print reliably (the build warns about this).
- The 2D laser-cutting workflow uses these STLs as geometric reference: see `..\Bismarckturm 2D`.
