<p align="center">
  <a href="https://swiftpackageindex.com/mesqueeb/Mirage/documentation">
    <img alt="logo" src="./MirageDesert/MirageDesert/Assets.xcassets/AppIcon.appiconset/MirageDesert.png" width="160" style="" />
  </a>
</p>

# Mirage 🏝️

[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fmesqueeb%2FMirage%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/mesqueeb/Mirage)
[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fmesqueeb%2FMirage%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/mesqueeb/Mirage)

```
.package(url: "https://github.com/mesqueeb/Mirage", from: "0.10.1")
```

A SwiftUI component library.

The rendered documentation can be found here: [swiftpackageindex.com/mesqueeb/Mirage/documentation](https://swiftpackageindex.com/mesqueeb/Mirage/documentation)

See the [design pillars](DESIGN_PILLARS.md) for Mirage’s component design principles.

## Components

### MButton

#### Kind

Choose from five button styles: primary, secondary, text, text primary and automatic.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/Kind/macos.png" alt="MButton kind on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Kind/ios.png" alt="MButton kind on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Kind/visionos.png" alt="MButton kind on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Label And Icon

Use a text label, an icon, or both together.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/LabelAndIcon/macos.png" alt="MButton label and icon on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/LabelAndIcon/ios.png" alt="MButton label and icon on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/LabelAndIcon/visionos.png" alt="MButton label and icon on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Primary

Show normal, active, busy and disabled primary buttons. macOS and iOS also show hover; macOS additionally shows keyboard focus and pressed states.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesPrimary/macos.png" alt="MButton states primary on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesPrimary/ios.png" alt="MButton states primary on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesPrimary/visionos.png" alt="MButton states primary on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Secondary

Show secondary buttons in each supported state.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesSecondary/macos.png" alt="MButton states secondary on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesSecondary/ios.png" alt="MButton states secondary on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesSecondary/visionos.png" alt="MButton states secondary on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Text

Show text buttons in each supported state.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesText/macos.png" alt="MButton states text on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesText/ios.png" alt="MButton states text on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesText/visionos.png" alt="MButton states text on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Text Primary

Show text primary buttons in each supported state.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesTextPrimary/macos.png" alt="MButton states text primary on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesTextPrimary/ios.png" alt="MButton states text primary on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesTextPrimary/visionos.png" alt="MButton states text primary on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Automatic

Show automatic buttons in each supported state. Hover uses the system appearance and is not shown separately.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesAutomatic/macos.png" alt="MButton states automatic on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesAutomatic/ios.png" alt="MButton states automatic on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesAutomatic/visionos.png" alt="MButton states automatic on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States Icon

Show icon-only primary buttons in each supported state.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesIcon/macos.png" alt="MButton states icon on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesIcon/ios.png" alt="MButton states icon on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/StatesIcon/visionos.png" alt="MButton states icon on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Icon

Use SF Symbols, rotations and horizontal mirroring.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/Icon/macos.png" alt="MButton icon on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Icon/ios.png" alt="MButton icon on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Icon/visionos.png" alt="MButton icon on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Tint

Inherit a tint or override it with a color or gradient.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/Tint/macos.png" alt="MButton tint on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Tint/ios.png" alt="MButton tint on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Tint/visionos.png" alt="MButton tint on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Width

Compare default, fixed and full-parent widths.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/Width/macos.png" alt="MButton width on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Width/ios.png" alt="MButton width on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Width/visionos.png" alt="MButton width on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Height

Compare default, fixed and full-parent heights.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/Height/macos.png" alt="MButton height on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Height/ios.png" alt="MButton height on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/Height/visionos.png" alt="MButton height on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Long Label

Long labels wrap, with or without an accompanying icon.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/LongLabel/macos.png" alt="MButton long label on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/LongLabel/ios.png" alt="MButton long label on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/LongLabel/visionos.png" alt="MButton long label on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Extra Content

Add custom trailing content to a button.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MButton/ExtraContent/macos.png" alt="MButton extra content on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/ExtraContent/ios.png" alt="MButton extra content on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MButton/ExtraContent/visionos.png" alt="MButton extra content on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

### MActionButtons

#### Action Buttons

Render a collection of actions as buttons.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/ActionButtons/macos.png" alt="MActionButtons action buttons on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/ActionButtons/ios.png" alt="MActionButtons action buttons on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/ActionButtons/visionos.png" alt="MActionButtons action buttons on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States

Configure individual actions as active, busy or disabled.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/States/macos.png" alt="MActionButtons states on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/States/ios.png" alt="MActionButtons states on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MActionButtons/States/visionos.png" alt="MActionButtons states on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

### MHorizontalRule

#### Width

Compare default, fixed and narrow separator widths.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Width/macos.png" alt="MHorizontalRule width on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Width/ios.png" alt="MHorizontalRule width on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Width/visionos.png" alt="MHorizontalRule width on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Height

Adjust the thickness of a separator.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Height/macos.png" alt="MHorizontalRule height on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Height/ios.png" alt="MHorizontalRule height on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Height/visionos.png" alt="MHorizontalRule height on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Color

Customize separator color and opacity.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Color/macos.png" alt="MHorizontalRule color on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Color/ios.png" alt="MHorizontalRule color on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MHorizontalRule/Color/visionos.png" alt="MHorizontalRule color on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

### MLink

#### Label And Icon

Show a link with text, an icon, or both.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MLink/LabelAndIcon/macos.png" alt="MLink label and icon on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MLink/LabelAndIcon/ios.png" alt="MLink label and icon on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MLink/LabelAndIcon/visionos.png" alt="MLink label and icon on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Content

Supply custom content alongside a link label.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MLink/Content/macos.png" alt="MLink content on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MLink/Content/ios.png" alt="MLink content on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MLink/Content/visionos.png" alt="MLink content on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

### MSegmentedControl

#### Options

Compare one, two and three options.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Options/macos.png" alt="MSegmentedControl options on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Options/ios.png" alt="MSegmentedControl options on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Options/visionos.png" alt="MSegmentedControl options on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Selection

The typed binding controls which segment is selected.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Selection/macos.png" alt="MSegmentedControl selection on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Selection/ios.png" alt="MSegmentedControl selection on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/Selection/visionos.png" alt="MSegmentedControl selection on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States

Compare enabled and disabled segments, a missing selection, and empty or single-option controls.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/States/macos.png" alt="MSegmentedControl states on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/States/ios.png" alt="MSegmentedControl states on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MSegmentedControl/States/visionos.png" alt="MSegmentedControl states on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

### MShareButton

#### Kind

Choose from the same five button styles as MButton.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Kind/macos.png" alt="MShareButton kind on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Kind/ios.png" alt="MShareButton kind on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Kind/visionos.png" alt="MShareButton kind on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Label And Icon

Show a share button with a label, an icon, or both.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/LabelAndIcon/macos.png" alt="MShareButton label and icon on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/LabelAndIcon/ios.png" alt="MShareButton label and icon on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/LabelAndIcon/visionos.png" alt="MShareButton label and icon on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### States

Show normal, active and disabled share buttons.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/States/macos.png" alt="MShareButton states on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/States/ios.png" alt="MShareButton states on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/States/visionos.png" alt="MShareButton states on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>

#### Tint

Inherit a tint or override it with a color or gradient.

<table>
  <thead>
    <tr>
      <th align="center">macOS</th>
      <th align="center">iOS</th>
      <th align="center">visionOS</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Tint/macos.png" alt="MShareButton tint on macOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Tint/ios.png" alt="MShareButton tint on iOS" width="240" /></td>
      <td align="center" valign="top"><img src=".github/examples/MShareButton/Tint/visionos.png" alt="MShareButton tint on visionOS" width="240" /></td>
    </tr>
  </tbody>
</table>
