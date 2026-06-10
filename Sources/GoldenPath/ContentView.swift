import SwiftUI

/// The primary user interface for the Golden Path example app.
public struct ContentView: View {
    @State private var statusMessage: String = "Welcome to Golden Path"

    public init() { }

    public var body: some View {
        VStack(spacing: 20) {
            Text(statusMessage)
                .font(.title)
                .accessibilityIdentifier(AppA11yIDs.welcomeLabel)

            Button("Refresh") {
                refresh()
            }
            .accessibilityIdentifier(AppA11yIDs.refreshButton)

            Button("Run Benchmark") {
                AppBenchmarks.runSampleBenchmark()
            }
            .accessibilityIdentifier(AppA11yIDs.benchmarkButton)
        }
        .padding()
    }

    private func refresh() {
        statusMessage = AppStrings.refreshMessage
    }
}

#if DEBUG
    #Preview {
        ContentView()
    }
#endif
