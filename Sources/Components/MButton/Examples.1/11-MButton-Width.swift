import SwiftUI

/// Compare default, fixed and full-parent widths.
public struct MButton_Width: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Default")
      MButton(action: {}, kind: .primary, label: "Fixed", width: 120)
      MButton(action: {}, kind: .primary, label: "Full", width: .infinity)
    }
    .frame(maxWidth: .infinity)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Width().padding() }
