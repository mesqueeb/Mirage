import SwiftUI

/// Compare default, fixed and full-parent heights.
public struct MButton_Height: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Default")
      MButton(action: {}, kind: .primary, label: "Fixed", height: 64)
      MButton(action: {}, kind: .primary, label: "Full", height: .infinity)
        .frame(height: 96)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Height().padding() }
