# Samsung-style navigation buttons — 1.0.22

This build follows the resource layout found in the Testnet theme that was confirmed to work on HyperOS 3.

## SystemUI resources

The MTZ contains the six navigation resources in both locations:

- res/drawable-xxhdpi/
- nightmode/res/drawable-xxhdpi/

Each location contains Back, Home and Recents in normal and dark-mode variants. The PNG canvas is 120×120 px (40dp at xxhdpi), matching the dimensions found in Testnet. Normal assets use white artwork with 80% maximum alpha; dark-mode assets use black artwork with 90% maximum alpha.

The button artwork keeps the Samsung-inspired outline style: a slim chevron, a hollow circular Home button and three vertical Recents strokes. No navigation-bar background or dimensions are changed.

## Button order

The theme changes button artwork, not the system key order. To match Samsung's default left-to-right layout (Recents, Home, Back), enable **Mirror buttons** under Settings → Home screen → System navigation → Buttons, if that option is available on the installed HyperOS build.

## Preserved

The 1.0.20 icon pipeline and original One UI mask are byte-identical. Only the theme version/description and the SystemUI navigation component are changed.
