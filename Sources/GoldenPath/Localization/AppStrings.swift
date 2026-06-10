import AppStrings
import Foundation

/// Localized strings used by the Golden Path app.
///
/// In a real app, these would be loaded via `AnvilStrings` to support
/// runtime localization and string management.
public enum AppStrings {
    public static var refreshMessage: String {
        // Integration point: load via AnvilStrings.
        "Refreshed!"
    }
}
