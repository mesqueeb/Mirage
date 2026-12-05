import SwiftUI

/// Customize separator color and opacity.
public struct MHorizontalRule_Color: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      Text("Default").font(.caption)
      MHorizontalRule()
      Text("Blue").font(.caption)
      MHorizontalRule(color: .blue)
      Text("Green, 40%").font(.caption)
      MHorizontalRule(color: .green.opacity(0.4))
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MHorizontalRule_Color().padding() }
