# Samsung Squircle for HyperOS

An icons-only Xiaomi MTZ theme that applies a Samsung One UI-inspired squircle mask to fallback app icons.

The theme does not replace individual app artwork. It provides the shared Xiaomi icon mask and its matching `ConfigIconMask` vector path so HyperOS can shape icons through its native theme resource pipeline.

## Build locally

Requires Python 3.10+.

```bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle.mtz
python -m unittest discover -s tests -v
```

The output is a normal `.mtz` file. Its root contains `description.xml`, an extensionless nested ZIP called `icons`, and a small preview image.

## GitHub Actions

Every push to `pastel-de-flango` builds the MTZ, runs structural tests, and uploads `samsung-squircle-mtz` as a 30-day workflow artifact. The workflow can also be run manually when GitHub exposes the dispatch control for the branch.

Open **Actions → Build Samsung Squircle MTZ → latest run → Artifacts** to download it.

## Shape tuning

```bash
python tools/build_mtz.py \
  --output dist/samsung-squircle.mtz \
  --exponent 4.0 \
  --content-scale 1.0
```

- `--exponent`: superellipse exponent. 2 is a circle; larger values become squarer. The default 4.0 is the Samsung-inspired squircle preset.
- `--content-scale`: scales the source icon content inside the mask. The default 1.0 preserves the full mapped size.

The PNG mask and the vector path in `transform_config.xml` are generated from the same geometry.

## Compatibility notes

- This is an icons-only theme. It does not modify the launcher APK, system framework, fonts, status bar, or other theme components.
- `UseDynamicIcon=true` is retained so HyperOS can keep its dynamic icon path.
- The package is structurally tested in CI, but the resulting MTZ still needs to be imported and visually tested on the target phone. Xiaomi's local theme import behavior varies by Themes version, region, and firmware.
- If the shape applies only to some apps, that indicates the system is preferring explicit icon artwork or another dynamic-icon resource for those apps.

## Format references

The package layout follows the documented MTZ convention: `description.xml` at the root and an extensionless `icons` ZIP containing `res/drawable-xxhdpi` resources. The icon transform uses Xiaomi's `IconTransform`, `ConfigIconMask`, and `PointsMapping` format.

- [MIUI / HyperOS MTZ structure notes](https://github.com/JMJAJ/mi-theme-studio/blob/main/docs/reverse-engineering.md)
- [HyperIconPack: Xiaomi mask and transform-config implementation](https://github.com/yungui314/HyperIconPack)
- [IconPack-to-MTZ compatibility notes](https://github.com/Adiker/IconPack-to-MTZ/blob/main/docs/COMPATIBILITY.md)

## License

MIT.
