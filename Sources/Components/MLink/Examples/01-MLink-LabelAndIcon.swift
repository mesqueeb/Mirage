import SwiftUI

/// Show a link with text, an icon, or both.
public struct MLink_LabelAndIcon: View {
  public init() {}

  public var body: some View {
    VStack(spacing: Space.md) {
      MLink(url: "https://github.com/mesqueeb/Mirage", label: "Mirage")
      MLink(url: "https://github.com/mesqueeb/Mirage", icon: "arrow.up.right")
      MLink(url: "https://github.com/mesqueeb/Mirage", label: "Mirage", icon: "arrow.up.right")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MLink_LabelAndIcon().padding() }
