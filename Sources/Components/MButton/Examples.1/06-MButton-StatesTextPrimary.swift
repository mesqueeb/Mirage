import SwiftUI

/// Show text primary buttons in each supported state.
public struct MButton_StatesTextPrimary: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .textPrimary, iconOnly: false)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesTextPrimary().padding() }
