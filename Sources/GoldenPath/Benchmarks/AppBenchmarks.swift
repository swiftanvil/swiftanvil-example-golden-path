import AnvilMacros
import BenchmarkKit
import Foundation

/// Demonstrates how to integrate AnvilBench and @Benchmark for performance measurement.
public enum AppBenchmarks {
    /// Runs a sample benchmark using BenchmarkKit.
    public static func runSampleBenchmark() {
        let start = ContinuousClock().now
        var sum = 0
        for i in 0 ..< 1_000_000 {
            sum &+= i
        }
        let duration = ContinuousClock().now.duration(to: start)
        print("Benchmark completed in \(duration) with sum \(sum)")
    }

    /// A function benchmarked by the @Benchmark macro.
    @Benchmark(iterations: 100)
    public func computeSum() -> Int {
        var sum = 0
        for i in 0 ..< 100_000 {
            sum &+= i
        }
        return sum
    }
}
