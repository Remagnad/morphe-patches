# Samsung-style navigation buttons — 1.0.32

This iteration is based on the approved 1.0.27 PNG artwork. All 12 normal/night-mode navigation PNGs are checked against their exact 1.0.27 SHA-256 hashes.

## Native spacing adjustment

The component contains one `theme_values.xml` at the root of `com.android.systemui`, using the Xiaomi Theme Editor catalogue format:

```xml
<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<MIUI_Theme_Values>
    <dimen name="navigation_key_width">48.000000dp</dimen>
</MIUI_Theme_Values>
```

There is no `template` attribute and no extra night-mode values file. This follows the plain root format shown in Xiaomi's official Theme Editor resource workflow and its public SystemUI resource catalog.

A decompiled MIUI SystemUI reference based on Android 16 uses `navigation_key_width=60dp`, `navigation_key_padding=0dp` and a separate centered `center_group` alongside the end-button group. Reducing the button container to 48dp gives the flexible space between side buttons and the centered Home button more room, while preserving the 48dp minimum clickable dimension.

This remains a device-specific test: the reference is not the POCO X6 Pro's own SystemUI build. The user's OS3.0.10.0.WNLMIXM ROM must confirm that its theme resource overlay consumes the value.

## Preserved

- All 12 navigation PNGs match their 1.0.27 SHA-256 hashes.
- The nested app `icons` archive retains the same five file contents.
- The icon mask, alpha convolution pipeline, resource paths, glyph artwork, and navigation-bar height are unchanged.
- The only addition is the single plain-format `com.android.systemui/theme_values.xml` file.
