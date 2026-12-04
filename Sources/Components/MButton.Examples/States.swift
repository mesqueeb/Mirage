import SwiftUI

public struct MButton_States: View {
  #if os(macOS)
    @FocusState private var isFocused: Bool
  #endif

  public init() {}

  public var body: some View {
    VStack(spacing: Space.sm) {
      MButton(action: {}, kind: .primary, label: "Normal")
      MButton(action: {}, kind: .primary, label: "Active", isActive: true)
      MButton(action: {}, kind: .primary, label: "Busy", isBusy: true)
      MButton(action: {}, kind: .primary, label: "Disabled", isDisabled: true)
      #if os(macOS)
        MButton(action: {}, kind: .primary, label: "Hovered")
        MButton(action: {}, kind: .primary, label: "Focused")
          .focused($isFocused)
        MButton(action: {}, kind: .primary, label: "Pressed")
      #else
        #if os(iOS)
          MButton(
            action: {},
            kind: .primary,
            label: "Hovered",
            tint: ButtonKind.primary.colorBackground(.accentColor, isHovering: true)
          )
          let hiddenCount = 2
        #else
          let hiddenCount = 3
        #endif
        ForEach(0..<hiddenCount, id: \.self) { _ in
          MButton(action: {}, kind: .primary, label: "")
            .hidden()
            .accessibilityHidden(true)
        }
      #endif
    }
    #if os(macOS)
      .defaultFocus($isFocused, true)
      .task {
        try? await Task.sleep(for: .milliseconds(250))
        isFocused = true
      }
    #endif
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_States().padding() }
