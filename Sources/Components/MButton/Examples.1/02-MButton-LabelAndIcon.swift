import SwiftUI

/// Use a text label, an icon, or both together.
public struct MButton_LabelAndIcon: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Play")
      MButton(action: {}, iconOnly: true, kind: .primary, label: "Play", icon: "play.fill")
      MButton(action: {}, kind: .primary, label: "Play", icon: "play.fill")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_LabelAndIcon().padding() }
