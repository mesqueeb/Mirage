import SwiftUI

/// Use SF Symbols, rotations and horizontal mirroring.
public struct MButton_Icon: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Original", icon: "arrow.turn.up.right")
      MButton(action: {}, kind: .primary, label: "Rotated", icon: MIcon.sfSymbol("arrow.turn.up.right").rotated(90))
      MButton(action: {}, kind: .primary, label: "Mirrored", icon: MIcon.sfSymbol("arrow.turn.up.right").mirroredHorizontally())
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Icon().padding() }
