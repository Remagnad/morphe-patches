# Samsung-style navigation buttons — 1.0.21

This build extends the tested 1.0.20 squircle package with a sparse `com.android.systemui` theme component.

## Resources

The component contains eight transparent xxhdpi images under `res/drawable-xxhdpi/`:

- Back, Home and Recents.
- Dark-mode variants for all three buttons.
- Back alternate and its dark-mode variant for the keyboard-visible navigation state.

The artwork follows Samsung's outline button language: a slim chevron, a hollow circular Home button and three vertical Recents strokes. The SystemUI component does not replace the navigation-bar background or change its dimensions.

## Button order

The theme replaces button artwork, not the system's key-order setting. To match Samsung's default left-to-right layout (Recents, Home, Back), enable **Mirror buttons** under Settings → Home screen → System navigation → Buttons, if that option is available on the installed HyperOS build. The alternative Xiaomi order remains functional without changing this setting.

## Preserved

The 1.0.20 icon pipeline, original One UI mask, icon helper layers and MTZ metadata format are retained. Only the theme version/description and the new `com.android.systemui` component are added.
