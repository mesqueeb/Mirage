import SwiftUI

/// Compare one, two and three options.
public struct MSegmentedControl_Options: View {
  public init() {}

  @State private var single = 1
  @State private var double = 1
  @State private var triple = 2

  public var body: some View {
    VStack(alignment: .leading, spacing: Space.md) {
      Text("One option").font(.caption)
      MSegmentedControl(selection: $single, options: [.init(value: 1, label: "One")])
      Text("Two options").font(.caption)
      MSegmentedControl(selection: $double, options: [.init(value: 1, label: "One"), .init(value: 2, label: "Two")])
      Text("Three options").font(.caption)
      MSegmentedControl(selection: $triple, options: [.init(value: 1, label: "A"), .init(value: 2, label: "B"), .init(value: 3, label: "C")])
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) { MSegmentedControl_Options().padding() }
