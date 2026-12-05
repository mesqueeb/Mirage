import SwiftUI

/// Customize the accent color of a share button.
public struct MShareButton_Tint: View {
  public init() {}

  private let item = URL(string: "https://github.com/mesqueeb/Mirage")!

  public var body: some View {
    VStack(spacing: Space.sm) {
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Indigo", icon: "square.and.arrow.up", tint: .indigo)
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Green", icon: "square.and.arrow.up", tint: .green)
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Orange", icon: "square.and.arrow.up", tint: .orange)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MShareButton_Tint().padding() }
