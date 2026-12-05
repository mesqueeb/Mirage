import SwiftUI

/// Supply custom content alongside a link label.
public struct MLink_Content: View {
  public init() {}

  public var body: some View {
    MLink(url: "https://github.com/mesqueeb/Mirage", label: "Documentation") {
      AnyView(Image(systemName: "book"))
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MLink_Content().padding() }
