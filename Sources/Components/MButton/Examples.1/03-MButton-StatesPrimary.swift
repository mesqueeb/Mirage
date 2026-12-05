import SwiftUI

/// Show normal, active, busy and disabled primary buttons. macOS and iOS also show hover; macOS additionally shows keyboard focus and pressed states.
public struct MButton_StatesPrimary: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .primary, iconOnly: false)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesPrimary().padding() }
