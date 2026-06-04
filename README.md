# Golden Path

A comprehensive SwiftUI example app demonstrating how all SwiftAnvil packages integrate together.

## Overview

Golden Path is the reference implementation showing best practices for wiring together:

- **AnvilNetwork** – HTTP client and request pipeline
- **AnvilFlags** – Feature flag evaluation
- **AnvilA11y** – Accessibility identifier management
- **AnvilStrings** – Localization and string resources
- **AnvilBench** – Performance benchmarking
- **AnvilDevMenu** – Debug menu integration

## Architecture

```
Sources/GoldenPath/
├── GoldenPathApp.swift      App entry point
├── ContentView.swift        Main SwiftUI view
├── Network/
│   └── APIClient.swift      AnvilNetwork wrapper
├── Features/
│   └── FeatureFlags.swift   AnvilFlags integration
├── Accessibility/
│   └── AppA11yIDs.swift     AnvilA11y IDs
├── Localization/
│   └── AppStrings.swift     AnvilStrings integration
└── Benchmarks/
    └── AppBenchmarks.swift  AnvilBench integration
```

## Requirements

- Swift 6+
- iOS 18+, macOS 15+, tvOS 18+, watchOS 11+, visionOS 2+
- StrictConcurrency enabled

## Building

```bash
swift build
```

## Testing

```bash
swift test
```

## License

MIT
