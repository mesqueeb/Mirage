import SwiftUI

/// Add custom trailing content to a button.
public struct MButton_ExtraContent: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Continue") {
        Image(systemName: "chevron.right")
      }
      MButton(action: {}, kind: .secondary, label: "Messages") {
        Text("3")
          .font(.caption.bold())
          .padding(6)
          .background(.primary.opacity(0.12), in: Capsule())
      }
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_ExtraContent().padding() }
