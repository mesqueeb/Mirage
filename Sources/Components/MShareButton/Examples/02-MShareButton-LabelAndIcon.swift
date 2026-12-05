import SwiftUI

/// Show a share button with a label, an icon, or both.
public struct MShareButton_LabelAndIcon: View {
  public init() {}

  private let item = URL(string: "https://github.com/mesqueeb/Mirage")!

  public var body: some View {
    VStack(spacing: Space.md) {
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Share")
      MShareButton(item: item, preview: SharePreview("Mirage"), iconOnly: true, kind: .primary, label: "Share", icon: "square.and.arrow.up")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Share", icon: "square.and.arrow.up")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MShareButton_LabelAndIcon().padding() }
