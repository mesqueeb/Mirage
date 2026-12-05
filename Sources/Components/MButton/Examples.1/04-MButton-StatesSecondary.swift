import SwiftUI

/// Show secondary buttons in each supported state.
public struct MButton_StatesSecondary: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .secondary, iconOnly: false)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesSecondary().padding() }
