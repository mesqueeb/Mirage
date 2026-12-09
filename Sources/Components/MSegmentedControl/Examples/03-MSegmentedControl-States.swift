import SwiftUI

/// Compare enabled and disabled segments, a missing selection, and empty or single-option controls.
public struct MSegmentedControl_States: View {
  public init() {}

  @State private var selection = 1
  @State private var missingSelection = 0
  private let options: [MSegmentedControl<Int>.Option] = [
    .init(value: 1, label: "Default"), .init(value: 2, label: "Square"),
  ]

  public var body: some View {
    VStack(alignment: .leading, spacing: Space.md) {
      Text("Enabled").font(.caption)
      MSegmentedControl(selection: $selection, options: options)
      Text("Disabled").font(.caption)
      MSegmentedControl(selection: $selection, options: options, isDisabled: true)
      Text("Disabled with one option").font(.caption)
      MSegmentedControl(selection: .constant(1), options: [.init(value: 1, label: "Default")], isDisabled: true)
      Text("No matching selection").font(.caption)
      MSegmentedControl(selection: $missingSelection, options: options)
      Text("No options").font(.caption)
      MSegmentedControl(selection: .constant(0), options: [])
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MSegmentedControl_States().padding() }
