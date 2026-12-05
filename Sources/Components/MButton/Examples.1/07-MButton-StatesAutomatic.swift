import SwiftUI

/// Show automatic buttons in each supported state. Hover uses the system appearance and is not shown separately.
public struct MButton_StatesAutomatic: View {
  public init() {}

  public var body: some View {
    MButtonStateExamples(kind: .automatic, iconOnly: false)
  }
}

#Preview(traits: .sizeThatFitsLayout) { MButton_StatesAutomatic().padding() }
