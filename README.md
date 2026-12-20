# Samsung Squircle for HyperOS

An icons-only Xiaomi MTZ theme that asks HyperOS's native icon loader to use a full-viewport adaptive-icon mask inspired by Samsung One UI.

This revision changes the rendering contract rather than only changing mask artwork.

## Native mask contract

The nested \`icons\` archive contains exactly one file: \`transform_config.xml\`.

It declares:

- \`SupportLayerIcon=true\`
- \`UseDynamicIcon=true\`
- \`ConfigIconMask\` with a full-bleed 0..100 path. The path reaches the top midpoint at \`(50, 0)\`.

It deliberately contains **no** \`icon_mask.png\`, \`icon_pattern.png\`, \`icon_background.png\`, \`icon_border.png\`, \`PointsMapping\`, or per-app PNGs. Those resources belong to the legacy bitmap compositor. The full-mask path is intended to keep MIUI on its native adaptive-icon route.

The contour is normalized from the rounded-square geometry found in the supplied reference MTZ, but expanded to the entire viewport. The original app artwork is not replaced.

## Build locally

Requires Python 3.10+.

\`\`\`bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle.mtz
python -m unittest discover -s tests -v
\`\`\`

The outer MTZ uses the current V17 \`<theme>\` metadata format and contains \`description.xml\`, the extensionless nested \`icons\` ZIP, and a card preview image. The preview image is not part of the icon resources.

## GitHub Actions

Every push to \`pastel-de-flango\` builds the MTZ and runs structural tests that reject legacy mask layers or transform elements. The \`samsung-squircle-mtz\` artifact is retained for 30 days.

Open **Actions → Build Samsung Squircle MTZ → latest run → Artifacts** to download it.

## Compatibility notes

- This is an icons-only theme. It does not modify the launcher APK, framework APK, SystemUI, fonts, status bar, or individual app artwork.
- The native contract mirrors the observed HyperOS framework expectations: full-viewport \`ConfigIconMask\`, \`SupportLayerIcon=true\`, and \`UseDynamicIcon=true\`.
- A path with an inset boundary, a \`PointsMapping\` program, or legacy \`icon_mask.png\` can route MIUI through the bitmap composition path instead of the native adaptive-mask path.
- CI validates the archive structure and XML contract. Only applying it through Xiaomi Themes on the target phone can confirm whether this HyperOS build accepts the contract.

## Format and implementation references

- [KeiHome native icon configuration research](https://github.com/hosizoraru/KeiHome/blob/54442ad1b1a9c0d9ffca8bb60d9a1f06cf44b6e1/docs/native-icon-configuration.md)
- [MonoIcon MIUI full-mask compatibility notes](https://github.com/Jerrey-liang/MonoIcon/blob/1960f4b72fa5a67e8b428b6350df224423f9e9dd/app/src/main/java/com/jerrey/monoicon/theme/render/IconShape.kt)

## License

MIT.
