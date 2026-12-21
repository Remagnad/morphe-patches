# Samsung-style navigation buttons — 1.0.27

This iteration is based directly on the tested 1.0.26 theme. It only recenters the navigation glyph artwork inside the existing 120 × 120 px PNG canvases.

## PNG positioning

- Recents: the three vertical strokes are centered together on x=60.
- Home: unchanged; it was already centered.
- Back: the chevron is centered on x=60.

The artwork keeps the 1.0.26 size, stroke widths, vertical placement, colours, opacity, resource paths, and normal/night-mode copies.

## Explicitly unchanged

The nested app `icons` archive keeps the same five files and their exact contents as 1.0.26. Tests verify their SHA-256 hashes.

No SystemUI layout dimensions, `theme_values.xml`, button-slot widths, touch targets, navigation-bar dimensions, masks, filters, or additional resources are changed.
