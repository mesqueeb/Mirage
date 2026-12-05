import SwiftUI

/// Override the default accent color.
public struct MButton_Tint: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.sm) {
      MButton(action: {}, kind: .primary, label: "Indigo", tint: .indigo)
      MButton(action: {}, kind: .primary, label: "Green", tint: .green)
      MButton(action: {}, kind: .primary, label: "Orange", tint: .orange)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Tint().padding() }
