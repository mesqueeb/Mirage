import SwiftUI

/// Adjust the thickness of a separator.
public struct MHorizontalRule_Height: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      Text("0.5 pt").font(.caption)
      MHorizontalRule(height: 0.5)
      Text("1 pt").font(.caption)
      MHorizontalRule()
      Text("4 pt").font(.caption)
      MHorizontalRule(height: 4)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MHorizontalRule_Height().padding() }
