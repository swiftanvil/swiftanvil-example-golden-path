import Foundation
import BenchmarkKit

/// Demonstrates how to integrate AnvilBench for performance measurement.
///
/// In a real app, this would use `BenchmarkKit` APIs to record and
/// report benchmark results.
public enum AppBenchmarks {
    /// Runs a sample benchmark.
    public static func runSampleBenchmark() {
        // Integration point: use BenchmarkKit to measure work.
        let start = ContinuousClock().now
        var sum = 0
        for i in 0..<1_000_000 {
            sum &+= i
        }
        let duration = ContinuousClock().now.duration(to: start)
        print("Benchmark completed in \(duration) with sum \(sum)")
    }
}
