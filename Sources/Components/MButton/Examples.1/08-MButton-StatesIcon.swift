import SwiftUI

/// Show icon-only primary buttons in each supported state.
public struct MButton_StatesIcon: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .primary, iconOnly: true)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesIcon().padding() }
