import SwiftUI

/// The typed binding controls which segment is selected.
public struct MSegmentedControl_Selection: View {
  public init() {}

  @State private var first = 1
  @State private var middle = 2
  @State private var last = 3

  private let options: [MSegmentedControl<Int>.Option] = [
    .init(value: 1, label: "A"),
    .init(value: 2, label: "B"),
    .init(value: 3, label: "C"),
  ]

  public var body: some View {
    VStack(spacing: Space.md) {
      MSegmentedControl(selection: $first, options: options)
      MSegmentedControl(selection: $middle, options: options)
      MSegmentedControl(selection: $last, options: options)
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MSegmentedControl_Selection().padding() }
