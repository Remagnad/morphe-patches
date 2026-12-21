# Samsung Squircle for HyperOS — icon zoom probe

Experimental fork of the verified **1.0.6** theme. The One UI Home Bézier contour, mask PNG and V17 package layout are unchanged.

## What this test changes

This build applies an **8% global artwork zoom** through the four PointsMapping target coordinates. The scale is centred on the original 90 × 90 mapping area:

- (0, 0) → (-3.6, -3.6)
- (0, 90) → (-3.6, 93.6)
- (90, 90) → (93.6, 93.6)
- (90, 0) → (93.6, -3.6)

The mask remains the exact One UI shape. Only the artwork mapping changes.

**Important: this is a diagnostic probe, not selective normalization.** A regular MTZ has one static PointsMapping; it cannot inspect each APK, measure transparent margins and choose a different scale for that APK at runtime. This probe therefore scales every icon image handled by this transform. Icons already filling their area may look too large or be clipped. Reapply version 1.0.6 to revert.

## Why test this

The immediate question is whether HyperOS applies this theme transform to the APK thumbnails shown by the File Manager. Compare the same small APK previews and a few normal icons:

- If the APK previews grow along with all other icons, the File Manager preview path likely uses this theme transform.
- If the APK previews do not change, they are likely rendered through a separate path that this icon-theme mapping does not control.
- If previews change but good icons become oversized, that confirms the theme hook is global rather than per-app.

This test does **not** claim that dynamic, per-APK normalization has been implemented. Android launchers can do that in their own icon-loading code (for example, Launcher3's IconNormalizer), but a declarative MTZ cannot run that algorithm by itself.

## Build locally

Requires Python 3.10+.

```bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle-1.0.7-probe.mtz
python -m unittest discover -s tests -v
```

## Source of the mask

The contour remains copied from IconShape.maskPath() in the moscas-caidas branch:

https://github.com/Remagnad/morphe-patches/blob/moscas-caidas/extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/IconShape.java

## GitHub Actions

Pushes to pastel-de-flango and icon-normalization-probe run the build and tests. The experimental branch uploads an artifact named samsung-squircle-normalization-probe.

## Safety / rollback

This package is experimental. Keep the verified 1.0.6 MTZ available and reapply it to restore the original neutral mapping. No files on main or moscas-caidas are changed by this branch.

## License

MIT.
