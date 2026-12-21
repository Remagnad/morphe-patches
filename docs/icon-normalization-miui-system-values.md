# MIUI system resource probe — 1.0.12

## Why this is a different route

The 1.0.11 test placed `OverridedIrregularContentWidth/Height` inside the icon component's `transform_config.xml`. It produced no visible change on the phone.

The next probe targets the resource used by the older MIUI `IconCustomizer` implementation directly. Its irregular-content branch reads:

```java
R.dimen.customizer_irregular_content_size
```

The decompiled class resolves that resource through `com.miui.system.internal.R`. The MIUI theme component catalog exposes a separate `com.miui.system` module with its own `theme_values.xml`. This probe therefore adds the resource override to the `com.miui.system` component, rather than `framework-miui-res`.

References:
- [MIUI IconCustomizer source — resource lookups](https://github.com/XEonAX/ANXMiuiApps/blob/master/src/ANXGallery/sources/miui/content/res/IconCustomizer.java)
- [MIUI theme component structure — com.miui.system module](https://avikalpa.gitbooks.io/miui-theme-book/content/theme_structure.html)
- [Example of the 50dp irregular-content resource value in a theme](https://github.com/MartinRGB/MTMIUITheme/blob/master/MyTheme/Martin%27s%20Theme/framework-miui-res/theme_values.xml)

## What changes in 1.0.12

The MTZ contains one additional component at its root:

`com.miui.system` → `theme_values.xml`

The file contains only:

```xml
<MIUI_Theme_Values>
    <dimen name="customizer_irregular_content_size">50.000000dp</dimen>
</MIUI_Theme_Values>
```

The 50dp target follows an existing MIUI theme example. This is a target content bound used by the historical per-drawable normalizer, not a fixed global zoom multiplier.

Everything in the icons component stays based on 1.0.6: the exact One UI mask path and PNG, identity PointsMapping, dynamic-icon flag, transparent helper layers, and absence of the 1.0.11 transform overrides. The regular-icon content dimension and the overall icon-size dimension are deliberately left untouched, so this probe changes only the irregular-content target.

## What this test can establish

If the current HyperOS build still uses this MIUI resource path and class of icon drawable, the visible artwork of irregular icons should be fitted toward the 50dp target on a per-icon basis. If it has no effect, this is evidence that the current launcher/theme pipeline no longer reads this legacy dimension for the affected icons; it does not prove that per-icon normalization is impossible by another route.

Apply 1.0.12, compare OnePlus Clock and One UI Home against 1.0.6, then restore 1.0.6 to roll back. Pay attention to whether the two icons change independently from the normal icons.

## Build and validation

```bash
python -m pip install -r requirements.txt
python tools/build_miui_system_values_probe.py --output dist/samsung-squircle-1.0.12-miui-system-values.mtz
python -m unittest discover -s tests -v
```

No changes are made to `main`, `moscas-caidas`, `pastel-de-flango`, or `investigate/oneui`.
