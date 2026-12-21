# Samsung Squircle — ScaleX/ScaleY probe 1.0.14

This isolated branch tests the native MIUI `IconCustomizer` matrix properties:

- `ScaleX value="1.25"`
- `ScaleY value="1.25"`

The test deliberately removes `PointsMapping`. In the recovered MIUI implementation, `makeIconMatrix()` chooses the point-mapping branch when one is present; the scale values are applied in the alternative matrix branch. Leaving the old identity mapping would therefore make this experiment inconclusive.

Only `transform_config.xml` changes. The One UI Home squircle mask, transparent auxiliary PNG layers, dynamic-icon flag, theme package structure and preview are retained from the verified 1.0.6 baseline.

## What this proves

A visible 25% enlargement would show that this HyperOS theme path honors the ScaleX/ScaleY transform. It does **not** prove per-icon automatic normalization: the transform is global, so already-correct icons may grow too.

No change would mean this path is ignored or unavailable in this HyperOS build; it would not invalidate the idea of constructing a different normalizer.

## Install and compare

Import `samsung-squircle-1.0.14-scale-xy.mtz` in Themes. Compare the same small-artwork icons and icons that already had the right size. Reapply the previous verified 1.0.6 theme to roll back.

## Build

```bash
python -m pip install -r requirements.txt
python tools/build_scale_xy_probe.py
python -m unittest discover -s tests -v
```

GitHub Actions uploads the MTZ as `samsung-squircle-1.0.14-scale-xy` after a successful push build.
