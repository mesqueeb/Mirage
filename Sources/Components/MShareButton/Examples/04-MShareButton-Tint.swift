import SwiftUI

/// Inherit a tint or override it with a color or gradient.
public struct MShareButton_Tint: View {
  public init() {}

  private let item = URL(string: "https://github.com/mesqueeb/Mirage")!

  public var body: some View {
    VStack(spacing: Space.sm) {
      MShareButton(
        item: item,
        preview: SharePreview("Mirage"),
        kind: .primary,
        label: "Inherited",
        icon: "square.and.arrow.up"
      )
      MShareButton(
        item: item,
        preview: SharePreview("Mirage"),
        kind: .primary,
        label: "Green",
        icon: "square.and.arrow.up",
        tint: .green
      )
      MShareButton(
        item: item,
        preview: SharePreview("Mirage"),
        kind: .primary,
        label: "Gradient",
        icon: "square.and.arrow.up",
        tint: LinearGradient(colors: [.purple, .blue], startPoint: .leading, endPoint: .trailing)
      )
    }
    .tint(.indigo)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MShareButton_Tint().padding() }
