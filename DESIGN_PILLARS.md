# Design pillars

A design pillar is a core principle that guides what belongs in Mirage and how we build and document it.

## Components are simple to use

The common case takes a short SwiftUI call that reads naturally. Use names that explain what the caller is choosing and defaults that make sense on their own. For example, a segmented control needs only a selection and its options.

## Components have a consistent look across platforms

Aim for the same recognizable appearance on macOS, iOS, and visionOS. A selected segment should look selected in the same way on all three, even when its size changes to suit a mouse, touch, or spatial input.

## Every component state has a runnable example

Developers can open a public component’s examples and see every state it supports. Include combinations that change its appearance or behavior, such as a selected segment in a disabled control. Show platform-specific states on the platforms that support them.
