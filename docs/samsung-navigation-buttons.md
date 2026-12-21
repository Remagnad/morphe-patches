# Samsung-style navigation buttons — 1.0.23

This revision refines the artwork using Samsung's Galaxy S26 navigation illustration and the working Testnet HOS3 assets as visual references.

## Visual geometry

All three glyphs use a 120 × 120 px transparent canvas (40dp at xxhdpi) and share the same optical center.

- **Recents:** three slim, square-ended vertical strokes. Visible bounds: 41 × 41 px.
- **Home:** rounded-square outline with curved corners, not a circle. Visible bounds: 41 × 41 px.
- **Back:** compact left-facing chevron. Visible bounds: 24 × 41 px.

The build tests compare each symbol's visible bounds and normalized alpha coverage against the decoded Testnet assets. This avoids treating a large canvas or stroke count as equivalent to visual size.

Light and dark variants retain the tested 80% and 90% maximum opacity.

## HyperOS 3 resource paths

The six resources are written in both:

- res/drawable-xxhdpi/
- nightmode/res/drawable-xxhdpi/

The files remain identical between the two trees, following the working Testnet package layout.

## Preserved

The 1.0.20 icon pipeline and original One UI icon mask remain byte-identical. The navigation-bar background, dimensions and button order are not changed.
