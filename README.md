# Samsung Squircle for HyperOS

An icons-only Xiaomi MTZ theme that applies a Samsung One UI-inspired global icon shape while preserving each app's original artwork.

This revision is based on the generic mask resources of the working \`MN.UI.HY.mtz\` reference. It deliberately does **not** copy its individual app icons, launcher, SystemUI, framework, clock widgets, wallpaper, or visual gradient pattern.

## What is reused from the working theme

Only the parts that define the system-wide icon shape:

- The 400 × 400 \`res/drawable-xxhdpi/icon_mask.png\` silhouette. Its visible pixels are black with transparent corners; it is not a white overlay.
- The exact cubic Bézier \`ConfigIconMask\` path, including \`weight="0"\`.
- The exact four-point \`PointsMapping\`, including the reference's negative outer coordinates and lower-right adjustment.
- \`SupportLayerIcon=false\`.
- \`UseDynamicIcon\` is intentionally omitted, matching the working reference.

The reference's \`icon_pattern.png\` is a separate grey/white gradient used by its visual design. It is not included here because the goal is shape-only. No \`icon_border.png\`, \`icon_background.png\`, or per-app PNGs are included.

## Build locally

Requires Python 3.10+.

\`\`\`bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle.mtz --content-scale 1.0
python -m unittest discover -s tests -v
\`\`\`

The output is a normal \`.mtz\` file. Its root contains \`description.xml\`, an extensionless nested ZIP called \`icons\`, and a preview image. The nested ZIP contains only \`transform_config.xml\` and the generic \`icon_mask.png\`.

## GitHub Actions

Every push to \`pastel-de-flango\` builds the MTZ, runs structural and pixel-level tests, and uploads \`samsung-squircle-mtz\` as a 30-day workflow artifact.

Open **Actions → Build Samsung Squircle MTZ → latest run → Artifacts** to download it.

## Content scale

\`\`\`bash
python tools/build_mtz.py --output dist/samsung-squircle.mtz --content-scale 1.0
\`\`\`

- \`--content-scale\`: scales the input icon inside the mask around the reference transform's centre coordinate. The default \`1.0\` reproduces the reference mapping exactly.

## Compatibility notes

- This is an icons-only theme. It does not modify the launcher APK, system framework, fonts, status bar, or other theme components.
- The PNG mask must remain black with alpha transparency. Changing its RGB fill to white changes the actual theme resource and can create a visible pale tile.
- The theme intentionally omits the reference's gradient pattern and all individually themed app artwork.
- CI verifies the exact mask dimensions, black RGB fill, transparent corners, Bézier path, transform weight, and PointsMapping. The MTZ still needs to be imported and visually tested on the phone.

## Format reference

- Working reference supplied by the repository owner: \`MN.UI.HY.mtz\`, from the repository's \`theme\` Release.
- [HyperIconPack: Xiaomi mask and transform-config implementation](https://github.com/yungui314/HyperIconPack)

## License

MIT.
