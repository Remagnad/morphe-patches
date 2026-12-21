# Samsung Squircle for HyperOS — scale test 1.0.8

This test is rebuilt from the verified 1.0.6 theme. The exact One UI Home Bézier mask, raster mask, transparent auxiliary layers, dynamic-icon flag and V17 package structure are retained.

## Single experiment

The only visual change is an 8% zoom of the source artwork mapping:

- Source rectangle: 3.333333..86.666667
- Destination rectangle: 0..90
- All mapping coordinates remain inside 0..90.

This crops a small amount from the outer edge of the source artwork and maps the remainder across the full icon area. Unlike the previous 1.0.7-probe, it does **not** send destination points outside the mapping range.

The test keeps the 1.0.6 One UI mask PNG byte-for-byte identical (SHA-256: 5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e). The ConfigIconMask Bézier path is also unchanged. The CI test verifies the exact mask hash and the in-range mapping.

## What this can and cannot prove

PointsMapping is a static mapping in the MTZ. It does not inspect each APK or conditionally enlarge only images that look small. This build checks whether the File Manager's APK preview path honors the same global artwork transform while preserving the squircle mask. Any icon rendered through that transform can be enlarged; this is not a per-icon content-aware normalizer.

Compare the problematic APK previews with several installed app icons that already looked correct. If the File Manager previews grow and remain squircle, we will have confirmed that its preview path uses this transform. If already-good icons also visibly grow, the MTZ transform is global and cannot by itself provide Android-style per-image normalization.

## Rollback

Reapply the verified 1.0.6 MTZ to restore the neutral mapping.

## Source of the squircle

The contour is copied from IconShape.maskPath() in the moscas-caidas branch:

https://github.com/Remagnad/morphe-patches/blob/moscas-caidas/extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/IconShape.java

## Build locally

```bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle-1.0.8-scale-test.mtz
python -m unittest discover -s tests -v
```

## GitHub Actions

The icon-normalization-probe branch builds and uploads samsung-squircle-scale-test-1.0.8.

## License

MIT.
