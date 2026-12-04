import SwiftUI

public struct MButton_Content: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MButton(action: {}, kind: .primary, label: "Play")
      MButton(action: {}, iconOnly: true, kind: .primary, label: "Play", icon: "play.fill")
      MButton(action: {}, kind: .primary, label: "Play", icon: "play.fill")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_Content().padding() }
