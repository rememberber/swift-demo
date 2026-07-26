# SwiftComponentGallery

A rich SwiftUI component demo for macOS. It is organized as a searchable gallery covering:

- Navigation, split views, tabs, toolbars, menus, links
- Text, images, SF Symbols, labels, badges
- Buttons, toggles, pickers, sliders, steppers, date and color controls
- Text fields, secure fields, editors, forms, focus, validation
- Lists, outlines, tables, grids, disclosure groups
- Layout primitives such as stacks, scroll views, lazy grids, `ViewThatFits`, and custom cards
- Progress, gauges, charts-like visualizations, timelines, canvas drawing
- Sheets, popovers, alerts, confirmation dialogs
- Animations, transitions, matched state, accessibility-friendly controls
- Five environment-driven custom themes with live switching
- Reusable button, toggle, progress, label, card, and design-token styles

## Themes and custom styles

Use the paint-palette menu in the window toolbar to switch between **Aurora**,
**Ocean**, **Sunset**, **Forest**, and the tactile **Smartisan OS** style. The
selection is saved with `@AppStorage`, so it is restored the next time the demo
starts. The **Themes & Styles** gallery page previews every definition and
demonstrates the custom component styles.

Theme values are defined in
`Sources/SwiftComponentGallery/GalleryTheme.swift` and installed through the
SwiftUI environment:

```swift
GalleryRootView()
    .environment(\.galleryStyle, theme.definition)
    .tint(theme.definition.accent)
```

To add another style, add a `GalleryTheme` case and return a
`GalleryStyleDefinition` for it. Because the enum conforms to `CaseIterable`,
the toolbar picker and preview gallery include the new theme automatically.

## Run

```bash
swift run
```

Or open this folder in Xcode and run the `SwiftComponentGallery` scheme.
