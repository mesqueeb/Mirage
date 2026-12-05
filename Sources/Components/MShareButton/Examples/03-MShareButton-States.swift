import SwiftUI

/// Show normal, active and disabled share buttons.
public struct MShareButton_States: View {
  public init() {}

  private let item = URL(string: "https://github.com/mesqueeb/Mirage")!

  public var body: some View {
    VStack(spacing: Space.sm) {
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Normal", icon: "square.and.arrow.up")
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Active", icon: "square.and.arrow.up", isActive: true)
      MShareButton(item: item, preview: SharePreview("Mirage"), kind: .primary, label: "Disabled", icon: "square.and.arrow.up", isDisabled: true)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MShareButton_States().padding() }
