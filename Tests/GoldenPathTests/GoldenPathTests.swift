import Testing
@testable import GoldenPath

struct GoldenPathTests {

    @Test
    func featureFlagsShowBenchmarks() {
        #expect(FeatureFlags.showBenchmarks == true)
    }

    @Test
    func featureFlagsEnableDebugMenu() {
        #expect(FeatureFlags.enableDebugMenu == true)
    }

    @Test
    func apiClientFetchStatus() async throws {
        let client = APIClient.shared
        let status = try await client.fetchStatus()
        #expect(status == "OK")
    }

    @Test
    func appStringsRefreshMessage() {
        #expect(AppStrings.refreshMessage == "Refreshed!")
    }

    @Test
    func accessibilityIDsAreNonEmpty() {
        #expect(!AppA11yIDs.welcomeLabel.isEmpty)
        #expect(!AppA11yIDs.refreshButton.isEmpty)
        #expect(!AppA11yIDs.benchmarkButton.isEmpty)
    }
}
