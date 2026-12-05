import SwiftUI

/// Configure individual actions as active, busy or disabled.
public struct MActionButtons_States: View {
  public init() {}

  public var body: some View {
    MActionButtons(actionButtons: [
      MActionButton(action: { _ in }, kind: .primary, label: "Normal"),
      MActionButton(action: { _ in }, kind: .primary, label: "Active", isActive: true),
      MActionButton(action: { _ in }, kind: .primary, label: "Busy", isBusy: true),
      MActionButton(action: { _ in }, kind: .primary, label: "Disabled", isDisabled: true),
    ])
  }
}

#Preview(traits: .sizeThatFitsLayout) { MActionButtons_States().padding() }
