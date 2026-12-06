// swift-tools-version: 6.4
import PackageDescription

let baseURL = "https://github.com/swift-cloud/serena-deps/releases/download/deps-2026.12.1"

#if os(macOS)
  let wgpuURL = "\(baseURL)/SerenaWGPU-macos.artifactbundle.zip"
  let wgpuChecksum = "bf354f51a23a51f09c76d77ae3c080bdf5d57d6765cb1b6f1735a8273c65f519"
#elseif os(Linux)
  let wgpuURL = "\(baseURL)/SerenaWGPU-linux.artifactbundle.zip"
  let wgpuChecksum = "3065503f8535bae6e05295aea46301889c2d614cfe0943cc7b5d924c620420a6"
#elseif os(Windows)
  let wgpuURL = "\(baseURL)/SerenaWGPU-windows.artifactbundle.zip"
  let wgpuChecksum = "b0f08c5a1faed5a80bdf8fb239e2c1026ef44ad85889b278d111e1eef45605eb"
#else
  let wgpuURL = "\(baseURL)/SerenaWGPU-all.artifactbundle.zip"
  let wgpuChecksum = "dc3bf19321a61c2caf44289548d64dc1e1493e268a0bf092b743e2e6e1337408"
#endif

let package = Package(
  name: "serena-wgpu-deps",
  products: [
    .library(name: "CWGPUNativeBin", targets: ["CWGPUNativeBin"]),
  ],
  targets: [
    .binaryTarget(
      name: "CWGPUNativeBin",
      url: wgpuURL,
      checksum: wgpuChecksum
    ),
  ]
)
