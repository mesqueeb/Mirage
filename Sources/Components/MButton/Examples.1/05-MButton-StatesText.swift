import SwiftUI

/// Show text buttons in each supported state.
public struct MButton_StatesText: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .text, iconOnly: false)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesText().padding() }
