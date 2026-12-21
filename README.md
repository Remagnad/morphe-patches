# Samsung Squircle — icon transform experiments

## 1.0.14 — ScaleX/ScaleY result

The HyperOS test confirmed that `ScaleX=1.25` and `ScaleY=1.25` are recognized. However, all icon artwork enlarged from the top-left origin, shifting down/right and clipping against the fixed bitmap.

The recovered legacy MIUI `IconCustomizer` implementation builds the ScaleX/ScaleY matrix in a way that scales from the origin. Its `TransX`/`TransY` values are parsed but are not consumed in that implementation's matrix builder, so they are not used as a speculative offset fix.

## 1.0.15 — centered 1.25x mapping

The next test replaces the identity `PointsMapping` with a symmetric crop-to-frame mapping:

- Source rectangle: (9, 9) to (81, 81)
- Destination rectangle: (0, 0) to (90, 90)
- Scale: 90 / 72 = 1.25x
- Both source and destination centers remain at (45, 45)

This should enlarge the artwork while keeping it centered. The ScaleX and ScaleY elements are absent because the legacy parser selects PointsMapping instead of the scale-matrix branch.

The One UI Home mask PNG, vector mask, transparent auxiliary layers, dynamic-icon setting and V17 package layout are retained.

## Test instructions

Import `samsung-squircle-1.0.15-centered-zoom.mtz` in Xiaomi Themes. Compare icons that were too small and icons that were already correctly sized. The transform is still global; this test does not yet implement per-icon auto-fit.

Reapply the known-good 1.0.6 theme to roll back.

## Build

```bash
python -m pip install -r requirements.txt
python tools/build_centered_mapping_probe.py
python -m unittest discover -s tests -v
```

GitHub Actions uploads `samsung-squircle-1.0.15-centered-zoom`.
