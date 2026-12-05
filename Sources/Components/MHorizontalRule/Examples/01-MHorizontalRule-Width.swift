import SwiftUI

/// Compare default, fixed and narrow separator widths.
public struct MHorizontalRule_Width: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      Text("Default").font(.caption)
      MHorizontalRule()
      Text("Fixed (120 pt)").font(.caption)
      MHorizontalRule(width: 120)
      Text("Narrow (48 pt)").font(.caption)
      MHorizontalRule(width: 48)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MHorizontalRule_Width().padding() }
