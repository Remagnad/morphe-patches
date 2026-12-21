# Per-icon content fitting probe — 1.0.11

This package is rebuilt from the verified Samsung Squircle 1.0.6 theme. The original mask, mask PNG, identity transform, transparent helper layers, dynamic icon flag and V17 metadata remain unchanged.

## Why this is different from the earlier zoom experiments

The Xiaomi `IconCustomizer` implementation used by MIUI reads the original bitmap's alpha bounds, detects whether the shape is regular or irregular, and calculates a separate scale ratio for that drawable. For irregular images, the target content bounds come from `customizer_irregular_content_size`, unless the theme supplies explicit overrides.

Relevant source:
- [IconCustomizer.java — getScaleRatio/getContentRatio](https://github.com/XEonAX/ANXMiuiApps/blob/master/src/ANXGallery/sources/miui/content/res/IconCustomizer.java)
- [IconCustomizer.java — transform_config parser](https://github.com/XEonAX/ANXMiuiApps/blob/master/src/ANXGallery/sources/miui/content/res/IconCustomizer.java)
- [Example MIUI theme using 44dp irregular bounds](https://github.com/ToxesFoxes/MIUI-Themes/blob/master/themes/material_theme/icons/transform_config.xml)

The relevant theme parameters are:
- `OverridedIrregularContentWidth`
- `OverridedIrregularContentHeight`

The transform parser reads their `value` as a dimension (for example, `44dp`). During icon generation, the system finds the non-transparent bounds of each BitmapDrawable and computes that image's own scale ratio to fit the target content area. Therefore 44dp is a **target visible-content size**, not a fixed 44dp zoom multiplier. A bitmap whose visible artwork is already 44dp gets a ratio near 1; a bitmap with smaller visible bounds gets a larger ratio.

## What 1.0.11 changes

Adds only these two elements to the original 1.0.6 `transform_config.xml`:

```xml
<OverridedIrregularContentWidth value="44dp" />
<OverridedIrregularContentHeight value="44dp" />
```

It does not change `PointsMapping`, `ConfigIconMask`, `SupportLayerIcon`, `UseDynamicIcon`, or any PNG layer.

## Expected scope and limitation

This setting affects the irregular-bitmap branch of the MIUI icon customization pipeline. It is not a general post-render hook for every Android Drawable. The inspected implementation performs content-bound normalization for `BitmapDrawable` inputs; adaptive or other Drawable types may use a different path. The source is a public MIUI implementation snapshot, so the 1.0.11 device test is specifically to confirm that the current HyperOS version still honors these parameters.

## Test steps

1. Apply 1.0.11 using the same Themes workflow.
2. Compare the OnePlus Clock and One UI Home icons with the 1.0.6 baseline.
3. Check the problematic APK previews, then inspect their installed launcher icons.
4. Pay attention to whether only the small irregular artwork grows while normal icons retain their previous size.
5. Reapply 1.0.6 to roll back.

## CI validation

The workflow verifies the byte-identical 1.0.6 mask PNG, exact One UI vector mask, identity mapping, transparent auxiliary layers, V17 metadata and the two 44dp override elements.

Build locally:

```bash
python -m pip install -r requirements.txt
python tools/build_content_fit_probe.py --output dist/samsung-squircle-1.0.11-content-fit.mtz
python -m unittest discover -s tests -v
```

No changes are made to `main`, `moscas-caidas`, `pastel-de-flango`, or `investigate/oneui`.
