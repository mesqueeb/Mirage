import SwiftUI

/// Choose from the same five button styles as MButton.
public struct MShareButton_Kind: View {
  public init() {}

  private let item = URL(string: "https://github.com/mesqueeb/Mirage")!

  public var body: some View {
    VStack(spacing: Space.sm) {
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Primary")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .secondary, label: "Secondary")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .text, label: "Text")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .textPrimary, label: "Text Primary")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .automatic, label: "Automatic")
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MShareButton_Kind().padding() }
