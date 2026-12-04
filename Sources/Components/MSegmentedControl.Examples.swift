import SwiftUI

public struct MSegmentedControl_Examples: View {
  private enum Size: Hashable { case small, medium, large }

  @State private var single: Size = .medium
  @State private var double: Size = .small
  @State private var triple: Size = .medium

  public init() {}

  public var body: some View {
    VStack(alignment: .leading, spacing: Space.md) {
      Text("One option")
      MSegmentedControl(selection: $single, options: [
        .init(value: .medium, label: "Medium")
      ])

      Text("Two options")
      MSegmentedControl(selection: $double, options: [
        .init(value: .small, label: "Small"),
        .init(value: .large, label: "Large"),
      ])

      Text("Three options")
      MSegmentedControl(selection: $triple, options: [
        .init(value: .small, label: "Small"),
        .init(value: .medium, label: "Medium"),
        .init(value: .large, label: "Large"),
      ])
    }
    .frame(width: 360)
  }
}
