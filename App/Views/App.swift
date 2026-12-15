
import SwiftUI

@main
struct BromidesApp: App {
    #if os(macOS)
    @NSApplicationDelegateAdaptor(MacAppDelegate.self) private var appDelegate
    #endif

    var body: some Scene {
        #if os(macOS)
        Settings {
            MacOnboardingView()
        }
        #else
        WindowGroup {
            OnboardingView()
        }
        #endif
    }
}

#if os(macOS)
private final class MacAppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        DispatchQueue.main.async {
            Self.openSettingsWindow()
        }
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if !flag {
            Self.openSettingsWindow()
        }
        return true
    }

    @MainActor
    private static func openSettingsWindow() {
        NSApp.activate(ignoringOtherApps: true)
        if let menuItem = NSApp.mainMenu?.items.first?.submenu?.items.first(where: {
            $0.keyEquivalent == "," && $0.keyEquivalentModifierMask == .command
        }), let action = menuItem.action {
            NSApp.sendAction(action, to: menuItem.target, from: menuItem)
        }
    }
}
#endif
