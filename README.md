# Samsung Squircle for HyperOS

An icons-only Xiaomi MTZ theme that applies a softer Samsung One UI-inspired squircle mask to fallback app icons.

The theme does not replace individual app artwork. It provides the shared Xiaomi icon mask and matching `ConfigIconMask` vector path so HyperOS can shape icons through its native theme resource pipeline.

## Build locally

Requires Python 3.10+.

```bash
python -m pip install -r requirements.txt
python tools/build_mtz.py --output dist/samsung-squircle.mtz
python -m unittest discover -s tests -v
```

The output is a normal `.mtz` file. Its root contains `description.xml`, an extensionless nested ZIP called `icons`, and a small preview image.

## GitHub Actions

Every push to `pastel-de-flango` builds the MTZ, runs structural tests, and uploads `samsung-squircle-mtz` as a 30-day workflow artifact.

Open **Actions → Build Samsung Squircle MTZ → latest run → Artifacts** to download it.

## Shape tuning

```bash
python tools/build_mtz.py \
  --output dist/samsung-squircle.mtz \
  --exponent 3.0 \
  --content-scale 1.0
```

- `--exponent`: superellipse exponent. 2 is a circle; larger values become squarer. The default 3.0 is softer and rounder than the first 4.0 build.
- `--content-scale`: scales the source icon content inside the mask. The default 1.0 preserves the full mapped size.

The PNG alpha mask and vector path in `transform_config.xml` are generated from the same geometry. The mask file carries no border artwork.

## No decorative frame

The nested `icons` archive includes the four generic Xiaomi icon resources:

- `icon_mask.png`: squircle alpha cut-out only.
- `icon_background.png`: fully transparent.
- `icon_pattern.png`: fully transparent.
- `icon_border.png`: fully transparent.

Most importantly, `transform_config.xml` sets `SupportLayerIcon=false`. This disables Xiaomi's decorative background/pattern/border layer composition while retaining `UseDynamicIcon=true` and the shared system mask. The previous build omitted this explicit setting, so the phone could still compose a light frame even though the auxiliary PNGs were empty.

## Compatibility notes

- This is an icons-only theme. It does not modify the launcher APK, system framework, fonts, status bar, or other theme components.
- `UseDynamicIcon=true` is retained so HyperOS can keep its dynamic icon path.
- CI checks the archive structure and key transform settings. The MTZ still needs to be imported and visually tested on the target phone.
- If a border remains after this version, the next diagnostic is to compare how Xiaomi Themes 3.0.2.23 interprets `SupportLayerIcon` on the target firmware.

## Format references

The package layout follows the MTZ convention: `description.xml` at the root and an extensionless `icons` ZIP containing `res/drawable-xxhdpi` resources. The transform configuration follows the Xiaomi `IconTransform`, `ConfigIconMask`, and `PointsMapping` format.

- [HyperIconPack: Xiaomi mask and transform-config implementation](https://github.com/yungui314/HyperIconPack)
- [Xiaomi/Honor icon layer reference](https://developer.huawei.com/consumer/en/doc/themes-specification11)

## License

MIT.
