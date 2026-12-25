import Foundation
import CoreGraphics
import Darwin

/// jbig2dec produces a sequence of tightly packed P4 images. Keep one private,
/// read-only mapping, and expand only the page and resolution being displayed.
final class JBIG2Document {
    static func canOpen(_ url: URL) -> Bool {
        url.isFileURL && ["jbig2", "jb2", "jb2e"].contains(url.pathExtension.lowercased())
    }

    private enum Failure: LocalizedError {
        case invalid
        var errorDescription: String? { L10n.format("无法解码“%@”，文件可能已损坏。", "JBIG2") }
    }

    private struct Page {
        let width: Int, height: Int, stride: Int, bytes: Range<Int>
    }
    private let data: Data
    private let pages: [Page]
    var pageCount: Int { pages.count }
    private static let limit = 512 * 1024 * 1024
    private static let magic: [UInt8] = [0x97, 0x4a, 0x42, 0x32, 13, 10, 26, 10]
    private static let cache: NSCache<NSString, JBIG2Document> = {
        let cache = NSCache<NSString, JBIG2Document>()
        cache.countLimit = 12
        cache.totalCostLimit = 64 * 1024 * 1024
        return cache
    }()
    private static let condition = NSCondition()
    private static var pending = Set<String>()

    /// A .jb2g is the optional global segment stream from pdfimages. Never
    /// enumerate it as a page, or treat a link to an unrelated file as input.
    static func globals(for url: URL) -> URL? {
        guard url.pathExtension.lowercased() == "jb2e" else { return nil }
        for suffix in ["jb2g", "JB2G"] {
            let sibling = url.deletingPathExtension().appendingPathExtension(suffix)
            if let attributes = try? FileManager.default.attributesOfItem(atPath: sibling.path),
               attributes[.type] as? FileAttributeType == .typeRegular { return sibling }
        }
        return nil
    }

    static func open(_ url: URL, request: ThumbnailRequest? = nil,
                     isCancelled: () -> Bool = { false }) throws -> JBIG2Document {
        func cancelled() -> Bool { request?.isCancelled == true || isCancelled() }
        guard !cancelled() else { throw CancellationError() }
        guard canOpen(url) else { throw Failure.invalid }
        let global = globals(for: url)
        let inputs = [global, url].compactMap { $0 }
        let key = try inputs.map { input -> String in
            let attrs = try FileManager.default.attributesOfItem(atPath: input.path)
            guard attrs[.type] as? FileAttributeType == .typeRegular,
                  let length = attrs[.size] as? NSNumber,
                  let date = attrs[.modificationDate] as? Date else { throw Failure.invalid }
            let inode = (attrs[.systemFileNumber] as? NSNumber)?.uint64Value ?? 0
            return "\(input.path)\0\(inode):\(length):\(date.timeIntervalSince1970.bitPattern)"
        }.joined(separator: "\0")

        // The file strip and main canvas often request the same file together.
        // A cancelled producer releases its slot for any still-live consumer.
        condition.lock()
        while pending.contains(key) && !cancelled() {
            _ = condition.wait(until: Date(timeIntervalSinceNow: 0.04))
        }
        if cancelled() { condition.unlock(); throw CancellationError() }
        if let book = cache.object(forKey: key as NSString) {
            condition.unlock()
            return book
        }
        pending.insert(key)
        condition.unlock()
        defer {
            condition.lock()
            pending.remove(key)
            condition.broadcast()
            condition.unlock()
        }
        let book = try decode(url, global: global, cancelled: cancelled)
        guard !cancelled() else { throw CancellationError() }
        if book.data.count <= cache.totalCostLimit {
            cache.setObject(book, forKey: key as NSString, cost: book.data.count)
        }
        return book
    }

    private static func physicalPath(_ url: URL) throws -> String {
        guard let path = realpath(url.path, nil) else { throw Failure.invalid }
        defer { free(path) }
        return String(cString: path)
    }

    private static func decode(_ url: URL, global: URL?, cancelled: () -> Bool) throws -> JBIG2Document {
        let input = try FileHandle(forReadingFrom: url)
        defer { try? input.close() }
        guard let prefix = try input.read(upToCount: 13), prefix.count == 13 else { throw Failure.invalid }
        let standalone = prefix.starts(with: magic)
        var expected: Int?
        if standalone && prefix[8] & 2 == 0 {
            expected = prefix[9...12].reduce(0) { ($0 << 8) | Int($1) }
        }
        let tool: URL
        if Bundle.main.bundleURL.pathExtension == "app", let resources = Bundle.main.resourceURL {
            tool = resources.appendingPathComponent("DocumentTools/jbig2dec")
        } else {
            tool = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("Resources/DocumentTools/jbig2dec")
        }
        let executable = try physicalPath(tool)
        let page = try physicalPath(url)
        let dictionary = try (standalone ? nil : global).map(physicalPath)
        let manager = FileManager.default
        let directory = manager.temporaryDirectory.appendingPathComponent("LumaView-JBIG2-" + UUID().uuidString)
        try manager.createDirectory(at: directory, withIntermediateDirectories: false, attributes: [.posixPermissions: 0o700])
        defer { try? manager.removeItem(at: directory) }
        let output = directory.appendingPathComponent("pages.pbm")
        let errors = directory.appendingPathComponent("errors")
        guard manager.createFile(atPath: output.path, contents: nil),
              manager.createFile(atPath: errors.path, contents: nil) else { throw Failure.invalid }
        let stdout = try FileHandle(forWritingTo: output), stderr = try FileHandle(forWritingTo: errors)
        defer { try? stdout.close(); try? stderr.close() }
        // Only inherited output descriptors are writable. Paths are passed as
        // parameters, never interpolated into sandbox rules or a shell command.
        let profile = """
        (version 1)
        (deny default)
        (allow process-exec (literal (param "TOOL")))
        (allow sysctl-read file-read-metadata)
        (allow file-map-executable (subpath "/System") (subpath "/usr/lib") (literal (param "TOOL")))
        (allow file-read-data (literal "/") (subpath "/System") (subpath "/usr/lib")
            (literal (param "TOOL")) (literal (param "PAGE")) (literal (param "GLOBAL")))
        (allow file-write-data (subpath (param "JOB")))
        """
        let task = Process()
        task.executableURL = URL(fileURLWithPath: "/usr/bin/sandbox-exec")
        var args = ["-D", "TOOL=\(executable)", "-D", "PAGE=\(page)", "-D", "GLOBAL=\(dictionary ?? page)",
                    "-D", "JOB=\(try physicalPath(directory))", "-p", profile, executable,
                    "-q", "-M", String(limit), "-t", "pbm", "-o", "-"]
        if let dictionary { args.append(dictionary) }
        else if !standalone { args.append("-e") }
        task.arguments = args + [page]
        task.currentDirectoryURL = directory
        task.environment = ["LC_ALL": "C", "PATH": "/usr/bin:/bin"]
        task.standardInput = FileHandle.nullDevice
        task.standardOutput = stdout
        task.standardError = stderr
        guard !cancelled() else { throw CancellationError() }
        try task.run()
        defer {
            if task.isRunning { kill(task.processIdentifier, SIGKILL); task.waitUntilExit() }
        }
        let deadline = ProcessInfo.processInfo.systemUptime + 90
        while task.isRunning {
            guard !cancelled() else { throw CancellationError() }
            guard ProcessInfo.processInfo.systemUptime < deadline,
                  try stdout.offset() <= limit, try stderr.offset() < 65536 else { throw Failure.invalid }
            Thread.sleep(forTimeInterval: 0.02)
        }
        task.waitUntilExit()
        // Even a fatal decoder error can yield exit status zero and a blank
        // partial page. In quiet mode fatal diagnostics still go to stderr.
        guard task.terminationReason == .exit, task.terminationStatus == 0,
              try stderr.offset() == 0, try stdout.offset() <= limit else { throw Failure.invalid }
        return try JBIG2Document(data: Data(contentsOf: output, options: .alwaysMapped), expected: expected)
    }

    private init(data: Data, expected: Int?) throws {
        var index = 0, pages: [Page] = []
        func number(endingWith delimiter: UInt8) throws -> Int {
            var value = 0
            while index < data.count, (48...57).contains(data[index]) {
                value = value * 10 + Int(data[index] - 48)
                guard value <= Int(Int32.max) else { throw Failure.invalid }
                index += 1
            }
            guard value > 0, index < data.count, data[index] == delimiter else { throw Failure.invalid }
            index += 1
            return value
        }
        while index < data.count {
            guard data[index...].starts(with: [80, 52, 10]), pages.count < 100_000 else { throw Failure.invalid }
            index += 3
            let width = try number(endingWith: 32), height = try number(endingWith: 10)
            let stride = (width + 7) / 8
            guard height <= (data.count - index) / stride else { throw Failure.invalid }
            let end = index + height * stride
            pages.append(Page(width: width, height: height, stride: stride, bytes: index..<end))
            index = end
        }
        guard !pages.isEmpty, expected == nil || expected == pages.count else { throw Failure.invalid }
        self.data = data
        self.pages = pages
    }

    func render(_ index: Int, maxDimension: Int) throws -> (image: CGImage, size: CGSize) {
        guard pages.indices.contains(index) else { throw Failure.invalid }
        let p = pages[index]
        let size = CGSize(width: p.width, height: p.height)
        let ratio = min(1, CGFloat(max(1, min(maxDimension, 8192))) / max(size.width, size.height),
                        sqrt(32_000_000 / (size.width * size.height)))
        let w = max(1, Int(size.width * ratio)), h = max(1, Int(size.height * ratio))
        let gray = CGColorSpaceCreateDeviceGray()
        // PBM stores black as 1, with the high bit first and padding per row.
        // The reversed decode array restores black ink on opaque white paper.
        guard let provider = CGDataProvider(data: data[p.bytes] as CFData),
              let original = CGImage(width: p.width, height: p.height, bitsPerComponent: 1,
                  bitsPerPixel: 1, bytesPerRow: p.stride, space: gray, bitmapInfo: [],
                  provider: provider, decode: [1, 0], shouldInterpolate: false, intent: .defaultIntent),
              let canvas = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8,
                  bytesPerRow: 0, space: gray, bitmapInfo: CGImageAlphaInfo.none.rawValue)
        else { throw Failure.invalid }
        canvas.interpolationQuality = ratio == 1 ? .none : .high
        canvas.draw(original, in: CGRect(x: 0, y: 0, width: w, height: h))
        guard let image = canvas.makeImage() else { throw Failure.invalid }
        return (image, size)
    }
}
