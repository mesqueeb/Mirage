import SwiftUI

/// Choose from five button styles: primary, secondary, text, text primary and automatic.
public struct MButton_Kind: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.sm) {
      MButton(action: {}, kind: .primary, label: "Primary")
      MButton(action: {}, kind: .secondary, label: "Secondary")
      MButton(action: {}, kind: .text, label: "Text")
      MButton(action: {}, kind: .textPrimary, label: "Text Primary")
      MButton(action: {}, kind: .automatic, label: "Automatic")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Kind().padding() }
