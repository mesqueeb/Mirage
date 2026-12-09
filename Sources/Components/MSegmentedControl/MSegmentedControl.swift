import SwiftUI

public struct MSegmentedControl<Value: Hashable>: View {
  public struct Option: Identifiable {
    public let value: Value
    public let label: LocalizedStringResource

    public var id: Value { value }

    public init(value: Value, label: LocalizedStringResource) {
      self.value = value
      self.label = label
    }
  }

  @Binding private var selection: Value
  private let options: [Option]
  private let isDisabled: Bool

  public init(selection: Binding<Value>, options: [Option], isDisabled: Bool = false) {
    self._selection = selection
    self.options = options
    self.isDisabled = isDisabled
  }

  private var singleOptionToSelect: Value? {
    guard options.count == 1, options[0].value != selection else { return nil }
    return options[0].value
  }

  public var body: some View {
    if !options.isEmpty {
      HStack(spacing: Space.xxs) {
        ForEach(options) { option in
          let isSelected = options.count == 1 || selection == option.value
          MButton(
            action: { selection = option.value },
            kind: isSelected ? .primary : .text,
            label: option.label,
            isDisabled: isDisabled,
            width: .infinity
          )
          .accessibilityLabel(Text(option.label))
          .accessibilityAddTraits(isSelected ? .isSelected : [])
        }
      }
      .padding(Space.xs)
      .background(Color.primary.opacity(0.08), in: RoundedRectangle(cornerRadius: mButtonCornerRadius + Space.xs))
      .accessibilityElement(children: .contain)
      .onChange(of: singleOptionToSelect, initial: true) { _, value in
        if let value { selection = value }
      }
    }
  }
}
