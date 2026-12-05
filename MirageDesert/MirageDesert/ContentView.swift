import SwiftUI
import Mirage

public enum MirageComponent: String, Codable, CaseIterable, Identifiable, Hashable {
  case MButton, MActionButtons, MHorizontalRule, MLink, MSegmentedControl, MShareButton, Typography
  case spinnerStress = "Spinner Stress"

  public var id: String { self.rawValue }
}

struct MaybeScrollView<Content: View>: View {
  private let useScrollView: Bool
  private let content: Content
  public init(useScrollView: Bool, @ViewBuilder content: @escaping () -> Content) {
    self.useScrollView = useScrollView
    self.content = content()
  }
  public var body: some View {
    if useScrollView { ScrollView([.horizontal, .vertical]) { content } } else { content }
  }
}

struct ContentView: View {
  @State private var component: MirageComponent? = .MButton
  @State private var useScrollView: Bool = true

  @ViewBuilder private var content: some View {
    if CommandLine.arguments.contains("--spinner-stress-demo") {
      SpinnerStressDemo()
    } else {
      componentGallery
    }
  }

  var body: some View { content }

  private func example<Content: View>(
    _ title: String, @ViewBuilder content: () -> Content
  ) -> some View {
    VStack(spacing: Space.md) {
      Text(title).font(.headline)
      content()
        .padding(Space.lg)
        .frame(width: 280)
    }
  }

  private var componentGallery: some View {
    TabView {
      Tab("Components", systemImage: "square.grid.2x2") {
        NavigationSplitView {
          Toggle("ScrollView", isOn: $useScrollView).padding(.bottom, Space.md)
          List(MirageComponent.allCases, id: \.self, selection: $component) { component in
            Text(component.rawValue)
          }
        } detail: {
          MaybeScrollView(useScrollView: useScrollView) {
            VStack(spacing: Space.lg) {
              switch component {
              case .MButton:
                example("Kind") { MButton_Kind() }
                example("Label And Icon") { MButton_LabelAndIcon() }
                example("States Primary") { MButton_StatesPrimary() }
                example("States Secondary") { MButton_StatesSecondary() }
                example("States Text") { MButton_StatesText() }
                example("States Text Primary") { MButton_StatesTextPrimary() }
                example("States Automatic") { MButton_StatesAutomatic() }
                example("States Icon") { MButton_StatesIcon() }
                example("Icon") { MButton_Icon() }
                example("Tint") { MButton_Tint() }
                example("Width") { MButton_Width() }
                example("Height") { MButton_Height() }
                example("Long Label") { MButton_LongLabel() }
                example("Extra Content") { MButton_ExtraContent() }
              case .MSegmentedControl:
                example("Options") { MSegmentedControl_Options() }
                example("Selection") { MSegmentedControl_Selection() }
              case .MShareButton:
                example("Kind") { MShareButton_Kind() }
                example("Label And Icon") { MShareButton_LabelAndIcon() }
                example("States") { MShareButton_States() }
                example("Tint") { MShareButton_Tint() }
              case .MActionButtons:
                example("Action Buttons") { MActionButtons_ActionButtons() }
                example("States") { MActionButtons_States() }
              case .MLink:
                example("Label And Icon") { MLink_LabelAndIcon() }
                example("Content") { MLink_Content() }
              case .MHorizontalRule:
                example("Width") { MHorizontalRule_Width() }
                example("Height") { MHorizontalRule_Height() }
                example("Color") { MHorizontalRule_Color() }
              case .Typography: Typography_Examples()
              case .spinnerStress: SpinnerStressDemo()
              case .none: Text("Select a component to see examples")
              }
            }
            .padding()
          }
        }
      }
    }
  }
}

#Preview { ContentView() }
