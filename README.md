# Samsung Squircle for HyperOS

An icons-only Xiaomi MTZ theme that uses the **same four cubic Bézier curves as the One UI Home icon mask**.

This revision changes only the geometry. The icon-resource layout stays on the earlier package contract: a raster mask, explicitly transparent background/pattern/border plates, and dynamic icon support. The V17 metadata from the current branch is retained.

## Exact One UI contour

The source of truth is the IconShape.maskPath() implementation in the moscas-caidas branch:

https://github.com/Remagnad/morphe-patches/blob/moscas-caidas/extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/IconShape.java

The four curves use these normalized coordinates:

- Start: (99, 50)
- Top: C(99, 6.935) (77.063, 1) (50, 1)
- Left: C(22.935, 1) (1, 6.935) (1, 50)
- Bottom: C(1, 93.063) (22.935, 99) (50, 99)
- Right: C(77.063, 99) (99, 93.063) (99, 50)

The original 1% inset is preserved. This is not a fitted superellipse or a rounded rectangle. The PNG mask and ConfigIconMask are generated from the same control points so the bitmap and vector paths cannot drift apart.

## Resource contract

The nested icons ZIP contains:

- transform_config.xml
- res/drawable-xxhdpi/icon_mask.png
- res/drawable-xxhdpi/icon_background.png (fully transparent)
- res/drawable-xxhdpi/icon_pattern.png (fully transparent)
- res/drawable-xxhdpi/icon_border.png (fully transparent)

SupportLayerIcon=false prevents decorative layer composition, while UseDynamicIcon=true retains dynamic icon support. The transparent placeholders are intentional: they prevent HyperOS from falling back to a default theme border, pattern or background.

No per-app artwork is replaced. The theme supplies only the global mask.

## Build locally

Requires Python 3.10+.

\`\`\`bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle.mtz
python -m unittest discover -s tests -v
\`\`\`

The outer MTZ uses the current V17 theme metadata format and contains description.xml, the extensionless nested icons ZIP, and a card preview image. The preview image is not part of the icon resources.

## GitHub Actions

Every push to pastel-de-flango builds the MTZ and runs tests that compare the transform path with the One UI source geometry, validate the raster alpha contour and reject unintended layers.

Open Actions → Build Samsung Squircle MTZ → latest run → Artifacts to download samsung-squircle-mtz.

## Compatibility notes

- This is an icons-only theme. It does not modify the launcher APK, framework APK, SystemUI, fonts, status bar, or individual app artwork.
- The mask geometry is copied from the One UI Home implementation, not merely inspired by it.
- CI verifies that the generated PNG and vector path use the same contour. Applying it through Xiaomi Themes on the phone is still required to confirm that Theme Manager renders it identically.

## License

MIT.
