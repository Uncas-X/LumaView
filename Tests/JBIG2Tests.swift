import AppKit
import CryptoKit
import ImageIO

@main
struct JBIG2Tests {
    static func main() throws {
        var count = 0
        func check(_ result: Bool, _ label: String) {
            guard result else { print("FAIL \(label)"); exit(1) }
            print("PASS \(label)")
            count += 1
        }
        func spin(_ ready: () -> Bool) -> Bool {
            let deadline = Date().addingTimeInterval(10)
            while !ready() && Date() < deadline { RunLoop.main.run(until: Date().addingTimeInterval(0.02)) }
            return ready()
        }
        func pixels(_ image: CGImage?) -> String {
            guard let image, image.bitsPerPixel == 8, let data = image.dataProvider?.data,
                  let bytes = CFDataGetBytePtr(data) else { return "" }
            var hash = SHA256()
            for y in 0..<image.height {
                hash.update(bufferPointer: UnsafeRawBufferPointer(start: bytes + y * image.bytesPerRow, count: image.width))
            }
            return hash.finalize().map { String(format: "%02x", $0) }.joined()
        }
        let annex = URL(fileURLWithPath: CommandLine.arguments[1]).resolvingSymlinksInPath()
        let root = annex.deletingLastPathComponent()
        let data = try Data(contentsOf: annex)
        let firstHash = "973a9ef092a826bac72b2f214ec54ad6b514aad31844cf9279115239b3d1ea0a"
        let lastHash = "75589842ff650cf6a3ec54173b17c4400c9a4d21bcaae30fe7b90554d44114e3"
        let doc = try DocumentMedia(url: annex)
        check(doc.pageCount == 3 && !doc.isVector && doc.format == "JBIG2", "T.88 Annex H opens as three raster pages")
        let first = try doc.page(at: 0), second = try doc.page(at: 1), last = try doc.page(at: 2)
        check(pixels(first.rasterImage) == firstHash && pixels(second.rasterImage) == firstHash, "Exact black/white pixels of both 64 × 56 pages")
        check(last.size == CGSize(width: 37, height: 8) && pixels(last.rasterImage) == lastHash, "Exact 37 × 8 page including last column and row padding")
        check((try? doc.page(at: 3)) == nil && (try? doc.page(at: -1)) == nil, "Invalid page indices fail safely")
        let small = try doc.page(at: 0, maxPixelDimension: 32)
        check(small.rasterImage?.width == 32 && small.size == first.size, "Bounded preview keeps source geometry")
        let copied = MediaCopy.rotated(last.rasterImage!, quarterTurns: 1)!
        check(copied.width == 8 && copied.height == 37 && MediaCopy.encodedImage(copied, type: .png) != nil
            && MediaCopy.encodedImage(copied, type: .tiff) != nil, "Rotated page copy supports PNG and TIFF")
        var preview: CGImage?
        doc.thumbnail(at: 2, maxPixelDimension: 24) { preview = $0 }
        check(spin { preview != nil } && preview?.width == 24, "Page filmstrip renders noninitial page")
        let alias = root.appendingPathComponent("带空格 (test).JB2")
        // Annex H segment 0 is the global dictionary. The first page ends at byte 400.
        var single = data.prefix(13)
        single[12] = 1
        single += data[13..<400] + data[849...]
        try single.write(to: alias)
        let book = try JBIG2Document.open(alias)
        check(try book.pageCount == 1 && pixels(book.render(0, maxDimension: 100).image) == firstHash, "Single-page uppercase alias and Unicode path")
        let loader = ImageLoader()
        var thumbnail: NSImage?, result: LoadedImage?
        loader.thumbnail(alias) { thumbnail = $0 }
        loader.load(alias) { result = try? $0.get() }
        check(spin { thumbnail != nil && result != nil } && pixels(result?.image) == firstHash, "Image loader and file filmstrip")
        let stream = root.appendingPathComponent("scan.jb2e"), global = root.appendingPathComponent("scan.jb2g")
        try data[48..<400].write(to: stream)
        check((try? JBIG2Document.open(stream)) == nil, "Fatal missing-dictionary diagnostic rejects bogus blank output")
        try data[13..<48].write(to: global)
        check(pixels(try JBIG2Document.open(stream).render(0, maxDimension: 512).image) == firstHash, "Paired PDF image stream and global dictionary")
        try data[13..<400].write(to: stream)
        try FileManager.default.removeItem(at: global)
        check(pixels(try JBIG2Document.open(stream).render(0, maxDimension: 512).image) == firstHash, "Self-contained embedded stream")
        let files = try ImageLibrary.collect(from: [stream])
        check(files.items.count == 3 && files.items[files.selectedIndex].url == stream && !ImageLibrary.isSupported(global),
              "Discovery selects the page and excludes .jb2g")
        let ticket = ThumbnailRequest()
        ticket.cancel()
        check((try? JBIG2Document.open(annex, request: ticket)) == nil, "Cancellation also suppresses a cache hit")
        let broken = root.appendingPathComponent("broken.jbig2")
        try data.prefix(400).write(to: broken)
        check((try? JBIG2Document.open(broken)) == nil, "Truncated multipage file never appears as a complete document")
        try Data("not a JBIG2 image".utf8).write(to: broken)
        check((try? JBIG2Document.open(broken)) == nil, "Malformed file is rejected")
        check(try Data(contentsOf: annex) == data, "Source unchanged")
        print("PASS: \(count) JBIG2 checks")
    }
}
