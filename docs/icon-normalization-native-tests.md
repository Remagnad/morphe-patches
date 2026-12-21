# Native HyperOS icon-fitting experiments

These experiments start from the verified Samsung Squircle 1.0.6 package. They do not change the One UI mask, mask PNG, transparent auxiliary layers, V17 metadata, preview, or dynamic-icon flag.

The goal is to test whether an explicit icon transform setting is preventing HyperOS from applying its own content-aware fitting rules to third-party app icons.

## Probe A — 1.0.9: omit PointsMapping

File: `samsung-squircle-1.0.9-native-fit.mtz`

Changes from 1.0.6:
- Removes the entire `PointsMapping` element instead of declaring an identity transform.
- Keeps `SupportLayerIcon=false`.
- Keeps `UseDynamicIcon=true`.
- Keeps the exact `ConfigIconMask` path and raster mask from 1.0.6.

Hypothesis: an explicit identity mapping may be taking ownership of the artwork transform and suppressing a native HyperOS fit stage. Omitting the mapping tests whether the platform's own default fitting behavior is restored while the theme still supplies the One UI mask.

## Probe B — 1.0.10: enable SupportLayerIcon

File: `samsung-squircle-1.0.10-layer-fit.mtz`

Changes from 1.0.6:
- Changes only `SupportLayerIcon` from `false` to `true`.
- Keeps the original identity `PointsMapping`.
- Keeps `UseDynamicIcon=true`.
- Keeps the exact `ConfigIconMask` and all image resources from 1.0.6.

Hypothesis: the HyperOS layer-icon path may have a native adaptive-icon handling step that is not used when layer support is disabled.

## Comparison procedure

1. Apply 1.0.9 and compare the same small third-party icons against icons that already looked correct.
2. Note whether the small artwork grows, whether the squircle remains, and whether normal icons change.
3. Reapply 1.0.6 before testing 1.0.10, so each experiment starts from the same baseline.
4. Apply 1.0.10 and repeat the same comparison.
5. Reapply 1.0.6 after testing.

The probes deliberately change only one configuration variable at a time. They are not a content-aware normalizer themselves. A successful result would show that HyperOS already has a native fitting step that the theme can delegate to; an unchanged result would rule out these two simple configuration paths.

## Validation

CI checks:
- the exact 1.0.6 One UI mask path and byte-identical `icon_mask.png`;
- the same transparent background, pattern and border resources;
- the same outer and inner MTZ package structure;
- the 1.0.9 mapping omission;
- the 1.0.10 layer-support flag change;
- the V17 metadata and separate versions.

Build locally:

```bash
python -m pip install -r requirements.txt
python tools/build_native_icon_tests.py --output-dir dist/native-icon-tests
python -m unittest discover -s tests -v
```

## Scope

Only the experimental branch `icon-normalization-native` is used. No changes are made to `main`, `moscas-caidas`, `pastel-de-flango`, or the One UI investigation branch `investigate/oneui`.
