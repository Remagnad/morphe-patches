# Samsung Squircle — per-app override probe 1.0.16

This experiment checks whether Xiaomi Themes accepts a package-specific static icon resource for **OnePlus Clock** (`com.oneplus.deskclock`).

The inner `icons` ZIP contains exactly one additional image:

`res/drawable-xxhdpi/com.oneplus.deskclock.png`

It is a conspicuous diagnostic clock graphic, not a replacement design. The original One UI squircle mask, transparent auxiliary PNGs, dynamic-icon flag, V17 metadata and neutral identity transform are retained. There is no global zoom, so other icons should remain as they were in the 1.0.6 baseline.

## What the test tells us

- If only OnePlus Clock changes to the diagnostic pink clock, package-specific icon lookup works through the imported MTZ. Then we can replace the diagnostic asset with an automatically normalized PNG derived from each app's original icon.
- If OnePlus Clock does not change, the package resource path or lookup precedence differs on this HyperOS build; we must inspect the imported `icons` archive and the actual ThemeResources lookup before building a normalizer around it.
- Other app icons should not enlarge, because the theme retains the neutral identity mapping.

The diagnostic icon is intentionally temporary. Reapply the known-good 1.0.6 theme to restore the original OnePlus Clock icon.

## Build

```bash
python -m pip install -r requirements.txt
python tools/build_per_app_override_probe.py
python -m unittest discover -s tests -v
```
