# Samsung-style navigation buttons — 1.0.31

This iteration starts from the tested 1.0.27 package. All 12 navigation PNG files remain byte-identical to 1.0.27, and the nested app-icon archive keeps its original contents.

## Native spacing adjustment

The SystemUI theme values now set `navigation_key_width` to `48.0dp` in both LightTemplate and DarkTemplate.

In Android's three-button navigation layout, the Back and Recents views sit outside flexible weighted spaces around Home. Narrower key slots leave more room for those flexible spaces, moving the side-button centers farther from Home. The 48dp width preserves the Android recommended minimum size for a clickable target.

This is a dimension-only change. It does not resize, redraw, recenter, recolor, or recompress any navigation PNG.

## Preserved

- All 12 SystemUI PNGs match the 1.0.27 SHA-256 hashes.
- The nested app `icons` archive and its five file contents are unchanged.
- The icon mask, alpha convolution pipeline, navigation resource paths, and navigation-bar height remain unchanged.
- Only `com.android.systemui/theme_values.xml` and its night-mode counterpart are added.
 
The dimension override still needs on-device confirmation because Xiaomi may customize the underlying SystemUI navigation layout.
