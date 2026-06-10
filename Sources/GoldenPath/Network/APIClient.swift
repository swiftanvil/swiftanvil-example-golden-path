import Foundation

/// A lightweight wrapper demonstrating how to integrate AnvilNetwork.
///
/// In a real app, this would import `AnvilNetwork` and delegate requests
/// through its HTTP client pipeline.
public actor APIClient {
    public static let shared = APIClient()

    private init() { }

    /// Performs a sample network fetch.
    ///
    /// - Returns: A mock response string.
    public func fetchStatus() async throws -> String {
        // Integration point: replace with AnvilNetwork request.
        try await Task.sleep(nanoseconds: 100_000_000)
        return "OK"
    }
}
