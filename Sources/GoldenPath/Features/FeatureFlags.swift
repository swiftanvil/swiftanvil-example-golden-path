import Foundation

/// Demonstrates how to integrate AnvilFlags for feature toggling.
///
/// In a real app, this would import `AnvilFlags` and read values from
/// the configured flag provider.
public enum FeatureFlags {
    /// Whether the benchmark button is visible.
    public static var showBenchmarks: Bool {
        // Integration point: read from AnvilFlags provider.
        true
    }

    /// Whether the debug menu is enabled.
    public static var enableDebugMenu: Bool {
        // Integration point: read from AnvilFlags provider.
        true
    }
}
