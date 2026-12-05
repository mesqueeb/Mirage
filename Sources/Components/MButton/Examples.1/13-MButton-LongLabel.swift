import SwiftUI

/// Long labels wrap, with or without an accompanying icon.
public struct MButton_LongLabel: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Save changes to your account", width: 200)
      MButton(action: {}, kind: .secondary, label: "Save changes to your account", icon: "checkmark", width: 200)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_LongLabel().padding() }
