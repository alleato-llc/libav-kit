import Foundation
import LibAVKit

// Usage: swift run --package-path site/samples samples <file.json>
//
// Encodes a short tune as every format, reads each back, and writes down what came of it.
guard CommandLine.arguments.count == 2 else {
    print("Say which file to write to.")
    exit(1)
}

let rate = 44_100, seconds = 10
let folder = FileManager.default.temporaryDirectory.appending(path: "samples-\(UUID())")
try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
defer { try? FileManager.default.removeItem(at: folder) }

/// Plucked notes over a bass, a little apart in the two ears.
func tune() -> [Int16] {
    let notes = [261.63, 329.63, 392, 523.25, 440, 392, 329.63, 293.66, 220, 261.63, 329.63, 440, 392, 329.63, 293.66, 246.94]
    return (0..<rate * seconds).flatMap { i -> [Int16] in
        let t = Double(i) / Double(rate)
        func pluck(_ at: Double) -> Double {
            guard at >= 0 else { return 0 }
            let step = Int(at / 0.25), since = at - Double(step) * 0.25
            let phase = 2 * Double.pi * notes[step % notes.count] * since
            return exp(-9 * since) * min(since * 400, 1) * (sin(phase) + 0.4 * sin(2 * phase) + 0.2 * sin(3 * phase))
        }
        let beat = t.truncatingRemainder(dividingBy: 1)
        let bass = 0.5 * exp(-2.5 * beat) * min(beat * 200, 1) * sin(2 * .pi * (Int(t / 2) % 2 == 0 ? 65.41 : 55) * t)
        let fade = min(1, (Double(seconds) - t) / 1.5)
        return [pluck(t) + 0.4 * pluck(t - 0.19) + bass, pluck(t) + 0.4 * pluck(t - 0.21) + bass]
            .map { Int16(max(-1, min(1, $0 * 0.42 * fade)) * 32_767) }
    }
}

func wav(_ samples: [Int16]) -> Data {
    var data = Data()
    func add(_ text: String) { data.append(contentsOf: text.utf8) }
    func add<T: FixedWidthInteger>(_ value: T) { withUnsafeBytes(of: value.littleEndian) { data.append(contentsOf: $0) } }
    let bytes = UInt32(samples.count * 2)
    add("RIFF"); add(36 + bytes); add("WAVEfmt "); add(UInt32(16)); add(UInt16(1)); add(UInt16(2))
    add(UInt32(rate)); add(UInt32(rate * 4)); add(UInt16(4)); add(UInt16(16)); add("data"); add(bytes)
    samples.forEach { add($0) }
    return data
}

let source = folder.appending(path: "source.wav")
try wav(tune()).write(to: source)

struct Result: Codable {
    let name: String, lossless: Bool
    /// Missing where this FFmpeg has no encoder for it.
    var codec: String?, bytes: Int?
}

struct Report: Codable {
    let seconds: Int, results: [Result], wave: [Float]
}

let results = try OutputFormat.allCases.map { format in
    var result = Result(name: format.displayName, lossless: format.isLossless)
    guard Encoder.isEncoderAvailable(for: format) else { return result }
    let file = folder.appending(path: "\(format.rawValue).\(format.fileExtension)")
    try Encoder().encode(
        inputURL: source, outputURL: file,
        config: ConversionConfig(
            outputFormat: format,
            sampleRate: format == .opus ? 48_000 : nil, // Opus has no 44.1 kHz
            destination: .folder(folder, template: nil)),
        progress: { _ in }, isCancelled: { false })
    let metadata = try MetadataReader().read(url: file)
    guard abs(metadata.duration - Double(seconds)) < 0.2 else { fatalError("\(format): \(metadata.duration) s") }
    result.codec = metadata.codec
    result.bytes = try file.resourceValues(forKeys: [.fileSizeKey]).fileSize
    return result
}

// The picture at the top is the FLAC, decoded again.
let decoder = Decoder()
try decoder.open(url: folder.appending(path: "flac.flac"))
var samples: [Float] = []
while true {
    do {
        try decoder.decodeNextFrame { samples.append(contentsOf: UnsafeBufferPointer(start: $0.channelData[0], count: $0.frameCount)) }
    } catch DecoderError.endOfFile {
        break
    }
}
decoder.close()
let bars = 160
let wave = (0..<bars).map { bar in
    let part = samples[bar * samples.count / bars..<(bar + 1) * samples.count / bars]
    return (part.map { abs($0) }.max()! * 1000).rounded() / 1000
}

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
try encoder.encode(Report(seconds: seconds, results: results, wave: wave))
    .write(to: URL(filePath: CommandLine.arguments[1]))
