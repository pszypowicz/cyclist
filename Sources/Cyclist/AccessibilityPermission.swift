import ApplicationServices

// The Accessibility API grant. From macOS 27.3 the user can limit it to
// chosen apps. AXIsProcessTrusted() is then true, but requests to the
// other apps fail with kAXErrorAPIDisabled, so only the all-applications
// check says whether every app is reachable. On 27.3 the prompt option
// shows no dialog and adds no row to the pane, so the + button in the
// pane is the only way to grant it.
enum AccessibilityPermission {
    enum State: String {
        case denied, someApps, allApps
    }

    static var state: State {
        guard AXIsProcessTrusted() else { return .denied }
        if #available(macOS 27.3, *) {
            let options = [kAXTrustedCheckOptionTargetBundleIdentifier as String:
                           kAXTrustedCheckTargetAllApplications] as CFDictionary
            return AXIsProcessTrustedWithOptions(options) ? .allApps : .someApps
        }
        return .allApps
    }

    // Returns whether the process is trusted for at least one app, and
    // asks the system to prompt when it is not. A partial grant is left
    // alone: the user chose it in the pane.
    static func request() -> Bool {
        // The SDK imports kAXTrustedCheckOptionPrompt as a mutable global,
        // which the Swift 6 language mode rejects. This is its value.
        let options = ["AXTrustedCheckOptionPrompt": true] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }

    // True where nothing but the pane's + button grants the permission.
    static var grantedOnlyInPane: Bool {
        if #available(macOS 27.3, *) { return true }
        return false
    }

    // The pane's title in System Settings > Privacy & Security.
    static var paneName: String {
        if #available(macOS 27.3, *) { return "System & App Protection Override" }
        return "Device Control and Data Access"
    }
}
