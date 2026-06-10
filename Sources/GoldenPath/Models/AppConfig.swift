import AnvilCore
import AnvilMacros
import Foundation

/// Demonstrates AnvilConfiguration for app settings and @AnvilInjectable.
@AnvilInjectable
public struct AppConfig: Codable, Sendable {
    public var apiEndpoint: String
    public var maxRetries: Int
    public var enableLogging: Bool
}

/// Demonstrates AnvilLogger for structured logging.
public actor AppLogger {
    private let logger = AnvilLogger()

    public init() { }

    public func logInfo(_ message: String) async {
        await logger.info(message)
    }

    public func logError(_ message: String) async {
        await logger.error(message)
    }

    public func allLogs() async -> [AnvilLogger.Entry] {
        await logger.allEntries
    }
}
