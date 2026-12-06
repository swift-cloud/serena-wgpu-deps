# serena-wgpu-deps

Prebuilt, SHA-256-verified **SE-0482** (`schemaVersion: "1.2"`, `type: "staticLibrary"`) SwiftPM binary target (`CWGPUNativeBin`) for `wgpu-native v29.0.1.1` (Apache-2.0 / MIT).

Hosted in a dedicated package separate from [`swift-cloud/serena-deps`](https://github.com/swift-cloud/serena-deps) so SwiftPM 6.4 trait-level pruning downloads **0 bytes** of `wgpu-native` when `BundledWGPU` is disabled (e.g., Apple platforms using native `SerenaMetal` or headless/Wasm builds).
