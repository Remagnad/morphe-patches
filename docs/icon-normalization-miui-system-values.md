# MIUI framework icon-normalization probe — 1.0.13

## Correction to 1.0.12

The 1.0.12 package was assembled with a root entry named `com.miui.system`. That was not the component layout demonstrated by the theme reference and therefore did not test the intended framework resource overlay.

The corrected package uses the theme component found in an existing MTZ project:

`framework-miui-res/theme_values.xml`

Reference theme:
- [MartinRGB/MTMIUITheme — framework-miui-res/theme_values.xml](https://github.com/MartinRGB/MTMIUITheme/blob/master/MyTheme/Martin%27s%20Theme/framework-miui-res/theme_values.xml)

## What changes in 1.0.13

The MTZ root contains a component archive named `framework-miui-res`. That archive contains exactly one file, `theme_values.xml`, with the three icon dimensions used by the example theme:

```xml
<MIUI_Theme_Values>
    <dimen name="customizer_icon_content_size">40.000000dp</dimen>
    <dimen name="customizer_irregular_content_size">50.000000dp</dimen>
    <dimen name="customizer_icon_size">50.000000dp</dimen>
</MIUI_Theme_Values>
```

The older MIUI `IconCustomizer` source refers to these dimensions when computing content and output sizes:
- [MIUI IconCustomizer source](https://github.com/XEonAX/ANXMiuiApps/blob/master/src/ANXGallery/sources/miui/content/res/IconCustomizer.java)

The 40/50/50dp values are copied from the existing theme example; they are not a guessed global zoom multiplier. This test checks whether the current HyperOS build consumes that framework component at all.

The `icons` archive remains based on 1.0.6: same One UI mask PNG and path, identity `PointsMapping`, dynamic-icon flag, and transparent helper layers. No extra `OverridedIrregularContentWidth/Height` flags are introduced.

## Important limitation

This is a compatibility probe, not proof that HyperOS 3 still performs the historical per-drawable normalization. In the historical implementation, alpha-bound fitting only applies to `BitmapDrawable`; `AdaptiveIconDrawable` is rendered with a ratio of 1.0. If the affected APK icons resolve to adaptive drawables in the current launcher, even a correctly loaded resource overlay may not enlarge their artwork.

## Test

Apply 1.0.13 and compare the OnePlus Clock and One UI Home artwork against the 1.0.6 baseline. Restore 1.0.6 to roll back. A change to unrelated regular icons would indicate that the framework dimensions are being consumed, but would not by itself prove per-icon fitting for the two target apps.

## Build and validation

```bash
python -m pip install -r requirements.txt
python tools/build_miui_system_values_probe.py --output dist/samsung-squircle-1.0.13-framework-values.mtz
python -m unittest discover -s tests -v
```

This corrected experiment is isolated on `icon-normalization-framework-values-corrected`. No changes are made to `main`, `moscas-caidas`, `pastel-de-flango`, or `investigate/oneui`.
