// swift-tools-version: 6.4
import PackageDescription

let baseURL = "https://github.com/swift-cloud/serena-deps/releases/download/deps-2026.12.0"

#if os(macOS)
  let wgpuURL = "\(baseURL)/SerenaWGPU-macos.artifactbundle.zip"
  let wgpuChecksum = "bcd52cf70b8b11812e67a09d5502d163ceb29bcb23cb266a48b8765961916ef2"
#elseif os(Linux)
  let wgpuURL = "\(baseURL)/SerenaWGPU-linux.artifactbundle.zip"
  let wgpuChecksum = "67bd26182f3374a5153068f6f40fb45ad282d0a27c94d7aa4d4855606793861c"
#elseif os(Windows)
  let wgpuURL = "\(baseURL)/SerenaWGPU-windows.artifactbundle.zip"
  let wgpuChecksum = "86e5f48784215bb2fe7635c493ef5260bea97847a2a187b9292c8b2f8191ee5e"
#else
  let wgpuURL = "\(baseURL)/SerenaWGPU-all.artifactbundle.zip"
  let wgpuChecksum = "40397f3bce3bd90ef6c83b1e28e6f8a3a7624ae621bf11a73f37b088c7851de1"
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
