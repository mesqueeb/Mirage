# Example screenshot generator

Run from the Mirage repository:

```sh
npm run examples
```

This discovers Swift files directly inside any `<Component>/Examples/` or `<Component>/Examples.<Number>/` directory under `Sources/`. Use `<Number>-<Component>-<Concept>.swift` so Swift filenames remain unique across components. The number controls display order and the component and number prefixes are omitted from the heading. Each file declares a view named `<Component>_<Concept>` with a public zero-argument initializer. The optional first `///` comment becomes the example description in the README.

For example:

```
Sources/Components/MButton/
  MButton.swift
  Examples.1/
    01-MButton-Kind.swift
    02-MButton-LabelAndIcon.swift
    03-MButton-StatesPrimary.swift
```

Numbered Examples directories come first in ascending numeric order (e.g. `Examples.1` before `Examples.2`). Unnumbered components follow alphabetically, and examples are sorted by filename. The generator renders all three platforms, writes the PNGs to `.github/examples/<Component>/<Concept>/`, and replaces the README's Components section. Other sections are retained. Release generation runs this command before the existing version bump and commit.

## Requirements

- macOS with Xcode selected, Node.js, and ImageMagick (`brew install imagemagick`).
- A visionOS simulator runtime. Leave the simulator facing its normal app window; the script automatically locates and crops the native glass window.
- Either an iOS simulator runtime or one connected, unlocked, developer-enabled iPhone via USB. The physical-device fallback builds and installs a temporary capture variant of MirageDesert using the project's existing signing configuration. It uses the MirageDesert development app identifier.

The script prefers an installed iOS simulator. Override device selection with `MIRAGE_IOS_DEVICE`, `MIRAGE_IOS_SIMULATOR`, or `MIRAGE_VISION_SIMULATOR` (device identifiers).

## Partial regeneration

```sh
npm run examples -- macos
npm run examples -- ios visionos
npm run examples -- visionos --example=MLink/Content
npm run examples -- --readme-only
```

Partial runs retain the other platforms' existing screenshots. Partial runs mark missing screenshots as not captured. The full run and README-only run require all three images. Native animation phases and visionOS room lighting may vary slightly between runs. The macOS and iOS hover examples use Mirage’s hover palette; macOS keyboard focus and pressed states are captured from the live native view.
