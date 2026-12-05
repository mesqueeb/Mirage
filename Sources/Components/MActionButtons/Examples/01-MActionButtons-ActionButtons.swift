import SwiftUI

/// Render a collection of actions as buttons.
public struct MActionButtons_ActionButtons: View {
  public init() {}

  public var body: some View {
    MActionButtons(actionButtons: [
      MActionButton(action: { _ in }, kind: .primary, label: "Continue", icon: "arrow.right"),
      MActionButton(action: { _ in }, kind: .secondary, label: "Favourite", icon: "heart"),
      MActionButton(action: { _ in }, kind: .text, label: "Cancel"),
    ])
  }
}

#Preview(traits: .sizeThatFitsLayout) { MActionButtons_ActionButtons().padding() }
