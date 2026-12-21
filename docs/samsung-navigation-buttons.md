# Samsung-style navigation buttons — 1.0.33

This iteration keeps the approved 1.0.27 navigation artwork unchanged. All 12 normal/night-mode PNGs are checked against their exact 1.0.27 SHA-256 hashes, and the five files inside the app icon archive retain their previously approved hashes.

## Weighted SystemUI spacing

The working reference supplied for this HyperOS 3 device uses weighted `config_navBarLayout` strings instead of dimension overrides. Its tested side margins were reduced from `.5W` to `.2W`, leaving the Recent and Back groups with more width and moving their touch areas together with their visible symbols.

This version makes a deliberately smaller follow-up adjustment from `.2W` to `.18W`. The button order and the `1WC` weighted center groups are retained.

The component writes these six SystemUI string resources in the root `theme_values.xml`:

- `config_navBarLayout`
- `config_navBarLayout_left`
- `config_navBarLayout_right`
- `config_navBarLayout_reverse`
- `config_navBarLayout_reverse_left`
- `config_navBarLayout_reverse_right`

Normal and reversed layouts preserve their respective Recent/Home/Back or Back/Home/Recent order. Quickstep and gesture-navigation strings are not changed.

## Preserved

- All 12 navigation PNGs match the approved 1.0.27 hashes byte-for-byte.
- The app icon archive retains the same five approved file contents.
- Mask, alpha convolution, glyph geometry, transparency, colors, image paths, and navigation-bar height are unchanged.
- The old `navigation_key_width` dimension experiment is removed; the only SystemUI layout change is the six weighted string resources.

The resource names and variants align with Xiaomi SystemUI string catalogs. The `.18W` value is a small increment from the known-working `.2W` setting; the final visual result still needs confirmation on OS3.0.10.0.WNLMIXM.
