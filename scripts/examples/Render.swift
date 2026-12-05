import SwiftUI

#if os(iOS)
import Mirage
import UIKit
#elseif os(macOS)
import AppKit
#endif

private let captureWidth: CGFloat = 280
private let capturePadding: CGFloat = 24

@MainActor private func exampleView(_ name: String) -> some View {
  makeExample(name)
    .padding(capturePadding)
    .frame(width: captureWidth)
    .accentColor(.blue)
    .environment(\.locale, Locale(identifier: "en_US"))
    .dynamicTypeSize(.large)
}

#if os(macOS)
private final class CaptureWindow: NSWindow {
  override var canBecomeKey: Bool { true }
  override var canBecomeMain: Bool { true }
}

@MainActor private final class PressedFrame { var image: NSBitmapImageRep? }

@main struct Render {
  @MainActor static func main() {
    UserDefaults.standard.set(4, forKey: "AppleAccentColor")
    let app = NSApplication.shared
    let directory = URL(fileURLWithPath: CommandLine.arguments[1])
    if CommandLine.arguments.contains("--static") {
      app.setActivationPolicy(.accessory)
      do {
        for name in exampleNames where !nativeStateExampleNames.contains(name) {
          try captureStatic(name, in: directory)
        }
      } catch {
        fputs("\(error)\n", stderr)
        exit(1)
      }
      return
    }
    app.setActivationPolicy(.regular)
    app.finishLaunching()
    Task { @MainActor in
      do {
        for name in exampleNames where nativeStateExampleNames.contains(name) {
          try await capture(name, in: directory)
        }
        app.terminate(nil)
      } catch {
        fputs("\(error)\n", stderr)
        exit(1)
      }
    }
    app.run()
  }

  @MainActor private static func captureStatic(_ name: String, in directory: URL) throws {
    let host = NSHostingView(rootView: exampleView(name).background(.white).environment(\.colorScheme, .light))
    let size = host.fittingSize
    let window = CaptureWindow(contentRect: NSRect(origin: .zero, size: size), styleMask: [.borderless], backing: .buffered, defer: false)
    window.contentView = host
    window.appearance = NSAppearance(named: .aqua)
    window.setFrameOrigin(NSPoint(x: -10000, y: -10000))
    window.makeKeyAndOrderFront(nil)
    host.layoutSubtreeIfNeeded()
    RunLoop.main.run(until: Date().addingTimeInterval(0.25))
    window.displayIfNeeded()
    defer { window.orderOut(nil) }
    guard let bitmap = host.bitmapImageRepForCachingDisplay(in: host.bounds) else { throw CaptureError.bitmap }
    host.cacheDisplay(in: host.bounds, to: bitmap)
    try save(bitmap, name: name, directory: directory)
  }

  @MainActor private static func capture(_ name: String, in directory: URL) async throws {
    let host = NSHostingView(rootView: exampleView(name).background(.white).environment(\.colorScheme, .light))
    let size = host.fittingSize
    let window = CaptureWindow(contentRect: NSRect(origin: .zero, size: size), styleMask: [.borderless], backing: .buffered, defer: false)
    window.contentView = host
    window.appearance = NSAppearance(named: .aqua)
    defer { window.orderOut(nil) }

    let pitch = (size.height - 2 * capturePadding + Space.sm) / 7
    let rowHeight = pitch - Space.sm
    func rowCenter(_ index: Int) -> CGFloat { capturePadding + CGFloat(index) * pitch + rowHeight / 2 }
    let pointer = NSEvent.mouseLocation
    window.setFrameOrigin(NSPoint(x: pointer.x - 8, y: pointer.y - size.height / 2))
    window.makeKeyAndOrderFront(nil)
    NSApplication.shared.activate()
    host.layoutSubtreeIfNeeded()
    try await Task.sleep(for: .milliseconds(900))

    let bitmap: @MainActor @Sendable () throws -> NSBitmapImageRep = {
      let view = host.superview ?? host
      window.displayIfNeeded()
      guard let image = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { throw CaptureError.bitmap }
      view.cacheDisplay(in: view.bounds, to: image)
      return image
    }
    let normal = try bitmap()
    let point = NSPoint(x: size.width / 2, y: size.height - rowCenter(6))
    let event: @MainActor @Sendable (NSEvent.EventType, Float) -> NSEvent = { type, pressure in
      NSEvent.mouseEvent(with: type, location: point, modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: window.windowNumber, context: nil, eventNumber: 0, clickCount: 1, pressure: pressure)!
    }
    // The native button tracks mouse-down in its own run loop. A common-mode timer samples that frame.
    let pressedFrame = PressedFrame()
    let timer = Timer(timeInterval: 0.4, repeats: false) { _ in
      MainActor.assumeIsolated {
        pressedFrame.image = try? bitmap()
        NSApplication.shared.postEvent(event(.leftMouseUp, 0), atStart: false)
      }
    }
    RunLoop.main.add(timer, forMode: .common)
    NSApplication.shared.postEvent(event(.leftMouseDown, 1), atStart: false)
    try await Task.sleep(for: .milliseconds(800))
    guard let pressed = pressedFrame.image else { throw CaptureError.bitmap }
    // Keep hover and keyboard focus from the first native frame, and the pressed row from the second.
    let scale = CGFloat(normal.pixelsHigh) / size.height
    let firstPixel = Int((rowCenter(6) - pitch / 2) * scale)
    for y in firstPixel..<normal.pixelsHigh {
      for x in 0..<normal.pixelsWide {
        if let color = pressed.colorAt(x: x, y: y) { normal.setColor(color, atX: x, y: y) }
      }
    }
    try save(normal, name: name, directory: directory)
  }

  @MainActor private static func save(_ bitmap: NSBitmapImageRep, name: String, directory: URL) throws {
    guard let png = bitmap.representation(using: .png, properties: [:]) else { throw CaptureError.bitmap }
    let output = directory.appending(path: name).appending(path: "macos.png")
    try FileManager.default.createDirectory(at: output.deletingLastPathComponent(), withIntermediateDirectories: true)
    try png.write(to: output, options: .atomic)
  }
}

#elseif os(iOS)
@main struct Render: App {
  var body: some Scene { WindowGroup { RenderController() } }
}

private struct RenderController: UIViewControllerRepresentable {
  func makeUIViewController(context: Context) -> CaptureController { CaptureController() }
  func updateUIViewController(_ controller: CaptureController, context: Context) {}
}

@MainActor private final class CaptureController: UIViewController {
  private var started = false

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    guard !started else { return }
    started = true
    UIApplication.shared.isIdleTimerDisabled = true
    Task {
      let directory = URL.documentsDirectory.appending(path: captureFolder)
      do {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        for name in exampleNames {
          try await capture(name, in: directory)
        }
        try Data().write(to: directory.appending(path: "complete"), options: .atomic)
      } catch {
        try? Data(String(describing: error).utf8).write(to: directory.appending(path: "error"), options: .atomic)
      }
      UIApplication.shared.isIdleTimerDisabled = false
    }
  }

  private func capture(_ name: String, in directory: URL) async throws {
    let host = UIHostingController(rootView: exampleView(name).background(.white).environment(\.colorScheme, .light))
    host.overrideUserInterfaceStyle = .light
    host.view.backgroundColor = .clear
    addChild(host)
    let size = host.sizeThatFits(in: CGSize(width: captureWidth, height: 2000))
    host.view.frame = CGRect(origin: CGPoint(x: (view.bounds.width - size.width) / 2, y: (view.bounds.height - size.height) / 2), size: size)
    view.addSubview(host.view)
    host.didMove(toParent: self)
    host.view.layoutIfNeeded()
    try await Task.sleep(for: .seconds(1))
    let format = UIGraphicsImageRendererFormat()
    format.scale = 2
    format.opaque = true
    let image = UIGraphicsImageRenderer(size: size, format: format).image { _ in
      host.view.drawHierarchy(in: host.view.bounds, afterScreenUpdates: true)
    }
    guard let png = image.pngData() else { throw CaptureError.bitmap }
    let output = directory.appending(path: name).appending(path: "ios.png")
    try FileManager.default.createDirectory(at: output.deletingLastPathComponent(), withIntermediateDirectories: true)
    try png.write(to: output, options: .atomic)
    host.willMove(toParent: nil)
    host.view.removeFromSuperview()
    host.removeFromParent()
  }
}

#elseif os(visionOS)
@main struct Render: App {
  var body: some Scene {
    WindowGroup { VisionCapture(name: CommandLine.arguments.last!) }
      .windowResizability(.contentSize)
  }
}

private struct VisionCapture: View {
  let name: String
  @State private var calibrating = true
  var body: some View {
    exampleView(name)
      .frame(minHeight: 150)
      .overlay(alignment: .topLeading) { marker }
      .overlay(alignment: .topTrailing) { marker }
      .overlay(alignment: .bottomLeading) { marker }
      .overlay(alignment: .bottomTrailing) { marker }
      .task {
        let signal = URL.documentsDirectory.appending(path: "capture")
        while !FileManager.default.fileExists(atPath: signal.path) {
          try? await Task.sleep(for: .milliseconds(100))
          if Task.isCancelled { return }
        }
        calibrating = false
        try? await Task.sleep(for: .milliseconds(500))
        try? Data().write(to: URL.documentsDirectory.appending(path: "ready"), options: .atomic)
      }
  }

  private var marker: some View {
    // Calibration marks exist only in the measurement frame, never the published screenshot.
    Rectangle().fill(Color(red: 1, green: 0, blue: 1))
      .frame(width: 8, height: 8)
      .opacity(calibrating ? 1 : 0)
      .allowsHitTesting(false)
  }
}
#endif

private enum CaptureError: Error { case bitmap }
