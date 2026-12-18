import CoreVideo
import Foundation
import NinebotDashCore

let input = URL(fileURLWithPath: CommandLine.arguments[1])
let session = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
let store = HotThemeStore(baseDirectory: session)
defer { try? FileManager.default.removeItem(at: session) }
let installed = try store.installFromZipData(
  Data(contentsOf: input), sourceKind: .zip, sourceURL: input.lastPathComponent, ownerSlug: "local")
let draw = DashboardRenderer(hotThemeStore: store)
let isEdge = installed.installId.hasSuffix("edge_strike")
let gear = isEdge ? [1, 2, 3, 5] : [0, 1, 2, 3, 5, 6]
let output = FileHandle.standardOutput
let limit = Int(CommandLine.arguments[2])!
let fps = 15.0
func smooth(_ x: Double) -> Double {
  let k = max(0, min(1, x))
  return k * k * (3 - 2 * k)
}
func velocity(_ s: Double) -> Double {
  let t = max(0, s)
  if t < 4 { return 8 + 19 * smooth(t / 3.1) }
  if t < 8 { return 27 - 12 * smooth((t - 4) / 3.05) }
  if t < 12 { return 15 + 22 * smooth((t - 8) / 3.2) }
  if t < 16 { return 37 + 23 * smooth((t - 12) / 3.3) }
  if t < 20 { return 60 - 18 * smooth((t - 16) / 3.1) }
  if t < 27 { return 42 + 58 * smooth((t - 20) / 6.25) }
  return 100 - 28 * smooth((t - 27) / 4.4)
}
var km = 12.6
var peak = 36.4
for i in 0..<limit {
  let t = Double(i) / fps
  let g = gear[min(gear.count - 1, i / (isEdge ? 120 : 60))]
  let cur = velocity(t)
  let accel = (cur - velocity(t - 1.0 / fps)) * fps / 35.30394
  let watts = accel < -0.015 ? accel * 4900.0 : min(10000.0, cur * 14.0 + accel * 18500.0)
  let displayW = t > 25.4 && t < 26.8 ? 10000.0 : watts
  peak = max(peak, cur)
  km += cur / fps / 3600
  let snap = TelemetrySnapshot(
    speedKmh: cur, maxSpeedKmh: peak, avgSpeedKmh: km * 3600.0 / (2546 + t), tripDistanceKm: km,
    tripDurationSec: 2546 + t, longitudinalG: accel, telemetrySource: .vehicleBLE,
    vehiclePowerWatts: displayW, peakPowerWatts: 10000, peakRegenWatts: -1950,
    vehicleBatteryPercent: 84, vehicleBatteryVoltage: 48.6, batterySourceKind: .smartBMS,
    vehicleRangeKm: 61.2, vehicleMainPowerOn: true, bleConnected: true,
    timestamp: Date(timeIntervalSince1970: 1_730_000_000 + t), isSimulated: false,
    dashboardConnected: true, maxScaleKmh: 100, tirePressure: .samplePreview,
    vehicleTripDistanceKm: km, vehicleRunningTimeSec: 2546 + t,
    weather: WeatherReading(temperatureC: 18), vehicleGear: VehicleGearReading.fromNinebotRaw(g))
  guard let pb = draw.renderPixelBuffer(snapshot: snap, selection: .hot(installed.installId)) else {
    fatalError("no frame")
  }
  CVPixelBufferLockBaseAddress(pb, .readOnly)
  let data = CVPixelBufferGetBaseAddress(pb)!
  let width = CVPixelBufferGetWidth(pb)
  let h = CVPixelBufferGetHeight(pb)
  let stride = CVPixelBufferGetBytesPerRow(pb)
  if i == 0 { FileHandle.standardError.write(Data("Size \(width) x \(h)\n".utf8)) }
  if stride == width * 4 {
    output.write(Data(bytes: data, count: stride * h))
  } else {
    for j in 0..<h { output.write(Data(bytes: data.advanced(by: j * stride), count: width * 4)) }
  }
  CVPixelBufferUnlockBaseAddress(pb, .readOnly)
}
