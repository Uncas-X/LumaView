// SPDX-License-Identifier: AGPL-3.0-or-later
import Foundation
import CoreGraphics

/// Finder extensions cannot run the command-line decoder. Link its library
/// in each sandbox, and retain only packed, one-bit pages for the reply.
struct JBIG2PreviewDocument {
    private final class Pages {
        var images = [CGImage]()
        var remaining = 64 * 1024 * 1024
        let firstOnly: Bool
        init(firstOnly: Bool) { self.firstOnly = firstOnly }

        func append(_ buffer: UnsafePointer<UInt8>, _ w: Int, _ h: Int, _ stride: Int) -> Bool {
            guard w > 0, h > 0, w <= 100_000, h <= 100_000, w * h <= 200_000_000,
                  stride == (w + 7) / 8, images.count < 4096 else { return false }
            if firstOnly && !images.isEmpty { return true }
            let bytes = h * stride
            guard bytes <= remaining else { return false }
            remaining -= bytes
            // JBIG2 sets a bit for black. DeviceGray normally uses 1 for white.
            guard let data = CGDataProvider(data: Data(bytes: buffer, count: bytes) as CFData),
                  let image = CGImage(width: w, height: h, bitsPerComponent: 1, bitsPerPixel: 1,
                                      bytesPerRow: stride, space: CGColorSpaceCreateDeviceGray(),
                                      bitmapInfo: [], provider: data, decode: [1, 0],
                                      shouldInterpolate: false, intent: .defaultIntent) else { return false }
            images.append(image)
            return true
        }
    }
    private let images: [CGImage]
    var count: Int { images.count }

    init(url: URL, firstOnly: Bool = false) throws {
        let input = try Self.read(url)
        let standalone = input.starts(with: [0x97, 0x4a, 0x42, 0x32, 13, 10, 26, 10])
        var expected: Int?
        if standalone {
            guard input.count >= 9 else { throw CocoaError(.fileReadCorruptFile) }
            if input[8] & 2 == 0 {
                guard input.count >= 13 else { throw CocoaError(.fileReadCorruptFile) }
                expected = input[9..<13].reduce(0) { ($0 << 8) | Int($1) }
            }
        }
        var dictionary = Data()
        if !standalone && url.pathExtension.lowercased() == "jb2e" {
            for ext in ["jb2g", "JB2G"] {
                let adjacent = url.deletingPathExtension().appendingPathExtension(ext)
                if let data = try? Self.read(adjacent) {
                    dictionary = data
                    break
                }
            }
        }
        let pages = Pages(firstOnly: firstOnly)
        let success = input.withUnsafeBytes { raw in
            dictionary.withUnsafeBytes { global in
                LVDecode(raw.bindMemory(to: UInt8.self).baseAddress, raw.count, !standalone,
                         global.bindMemory(to: UInt8.self).baseAddress, global.count,
                         Unmanaged.passUnretained(pages).toOpaque()) { opaque, buffer, w, h, stride in
                    guard let opaque, let buffer else { return false }
                    return Unmanaged<Pages>.fromOpaque(opaque).takeUnretainedValue().append(buffer, w, h, stride)
                }
            }
        }
        guard success, !pages.images.isEmpty, firstOnly || expected == nil || expected == pages.images.count else {
            throw CocoaError(.fileReadCorruptFile)
        }
        images = pages.images
    }

    private static func read(_ url: URL) throws -> Data {
        guard url.isFileURL else { throw CocoaError(.fileReadUnsupportedScheme) }
        let fd = open(url.path, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
        guard fd >= 0 else { throw CocoaError(.fileReadNoPermission) }
        let handle = FileHandle(fileDescriptor: fd, closeOnDealloc: true)
        defer { try? handle.close() }
        var info = stat()
        guard fstat(fd, &info) == 0, info.st_mode & S_IFMT == S_IFREG,
              info.st_size > 0, info.st_size <= 32 * 1024 * 1024 else { throw CocoaError(.fileReadTooLarge) }
        guard let data = try handle.read(upToCount: Int(info.st_size) + 1), data.count == info.st_size else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return data
    }

    // A PDF reply lets Quick Look navigate pages without any auxiliary files.
    func pdf() throws -> Data {
        let data = NSMutableData()
        guard let consumer = CGDataConsumer(data: data as CFMutableData),
              let context = CGContext(consumer: consumer, mediaBox: nil, nil) else { throw CocoaError(.fileReadUnknown) }
        for page in images {
            var box = CGRect(x: 0, y: 0, width: page.width, height: page.height)
            context.beginPage(mediaBox: &box)
            context.draw(page, in: box)
            context.endPage()
        }
        context.closePDF()
        return data as Data
    }

    func image(maxDimension: Int) throws -> CGImage {
        let source = images[0]
        let size = CGSize(width: source.width, height: source.height)
        let ratio = min(1, CGFloat(maxDimension) / max(size.width, size.height),
                        sqrt(32_000_000 / (size.width * size.height)))
        let w = max(1, Int(round(size.width * ratio))), h = max(1, Int(round(size.height * ratio)))
        guard let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0,
                                  space: CGColorSpaceCreateDeviceGray(), bitmapInfo: 0) else {
            throw CocoaError(.fileReadUnknown)
        }
        ctx.interpolationQuality = .high
        ctx.draw(source, in: CGRect(x: 0, y: 0, width: w, height: h))
        guard let image = ctx.makeImage() else { throw CocoaError(.fileReadUnknown) }
        return image
    }
}
