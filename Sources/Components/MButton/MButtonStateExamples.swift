import SwiftUI

struct MButtonStateExamples: View {
  let kind: ButtonKind
  let iconOnly: Bool

  #if os(macOS)
    @FocusState private var isFocused: Bool
  #endif

  private var rowHeight: CGFloat {
    #if os(macOS)
      36
    #elseif os(iOS)
      44
    #else
      56
    #endif
  }

  var body: some View {
    VStack(spacing: Space.sm) {
      row("Normal") { button("Normal") }
      row("Active") { button("Active", isActive: true) }
      row("Busy") { button("Busy", isBusy: true) }
      row("Disabled") { button("Disabled", isDisabled: true) }
      #if os(macOS) || os(iOS)
        if kind == .automatic {
          hiddenRow
        } else {
          row("Hovered") { hoveredButton }
        }
      #else
        hiddenRow
      #endif
      #if os(macOS)
        row("Focused") { button("Focused").focused($isFocused) }
        row("Pressed") { button("Pressed") }
      #else
        hiddenRow
        hiddenRow
      #endif
    }
    #if os(macOS)
      .defaultFocus($isFocused, true)
      .task {
        try? await Task.sleep(for: .milliseconds(250))
        isFocused = true
      }
    #endif
  }

  private func button(
    _ label: LocalizedStringResource,
    isActive: Bool = false,
    isBusy: Bool = false,
    isDisabled: Bool = false
  ) -> some View {
    #if os(visionOS)
      let busyTint: Color? = nil
    #else
      // A concrete tint avoids recursive accent-color resolution in the native busy indicator.
      let busyTint: Color? = isBusy && (kind == .textPrimary || kind == .automatic) ? .blue : nil
    #endif
    return MButton(
      action: {}, iconOnly: iconOnly, kind: kind, label: label, icon: iconOnly ? "play.fill" : nil,
      isActive: isActive, isBusy: isBusy, isDisabled: isDisabled,
      tint: busyTint
    )
  }

  private var hoveredButton: some View {
    let presentation = MButtonPresentation(
      iconOnly: iconOnly, kind: kind, label: "Hovered", icon: iconOnly ? "play.fill" : nil,
      isActive: false, isBusy: false, isDisabled: false, help: nil, tint: nil, width: nil, height: nil
    )
    return Button(action: {}) {
      presentation.label(spinnerRotation: 0, isHovering: true) { EmptyView() }
    }
    .mButtonAppearance(presentation, isHovering: .constant(true))
  }

  private var hiddenRow: some View {
    row("") { button("") }.hidden().accessibilityHidden(true)
  }

  private func row<Content: View>(
    _ label: LocalizedStringResource, @ViewBuilder content: () -> Content
  ) -> some View {
    ZStack {
      content()
      if iconOnly {
        HStack {
          Text(label).font(.caption)
          Spacer()
        }
      }
    }
    .frame(height: rowHeight)
  }
}
