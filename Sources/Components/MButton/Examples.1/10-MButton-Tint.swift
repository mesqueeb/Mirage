import SwiftUI

/// Inherit a tint or override it with a color or gradient.
public struct MButton_Tint: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.sm) {
      MButton(action: {}, kind: .primary, label: "Inherited")
      MButton(action: {}, kind: .primary, label: "Green", tint: .green)
      MButton(
        action: {},
        kind: .primary,
        label: "Gradient",
        tint: LinearGradient(colors: [.purple, .blue], startPoint: .leading, endPoint: .trailing)
      )
    }
    .tint(.indigo)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Tint().padding() }
