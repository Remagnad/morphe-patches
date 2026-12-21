# Samsung-style navigation buttons — 1.0.24

This revision makes the three navigation symbols approximately 10% larger than 1.0.23 and opens the visual gaps between them.

## Geometry

The PNG canvas remains 120 × 120 px (40dp at xxhdpi). The visible glyphs are 45 px tall, up from 41 px in 1.0.23.

- Recents: 45 × 45 px, shifted 8 px left.
- Home: 45 × 45 px, kept centered.
- Back: 24 × 45 px, shifted 8 px right.

The outward shifts assume the Samsung button order: Recents, Home, Back. They move the artwork inside each existing icon canvas; they do not change the operating system's button slots or navigation-bar dimensions.

## HyperOS 3 resources

The six normal and dark-mode resources are written in both res/drawable-xxhdpi/ and nightmode/res/drawable-xxhdpi/. Normal and night-mode images remain byte-identical.

## Preserved

The 1.0.20 icon pipeline and original One UI icon mask remain byte-identical. The navigation-bar background and system layout are not replaced.
