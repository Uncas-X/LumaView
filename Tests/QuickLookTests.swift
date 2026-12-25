import Foundation
import CoreGraphics
import CryptoKit

@main
enum QuickLookTests {
    static func main() throws {
        var count = 0
        func check(_ ok: Bool, _ label: String) {
            guard ok else { print("FAIL \(label)"); exit(1) }
            print("PASS \(label)")
            count += 1
        }
        func pixels(_ img: CGImage) -> String {
            guard img.bitsPerPixel == 8, let data = img.dataProvider?.data,
                  let ptr = CFDataGetBytePtr(data) else { return "" }
            var hash = SHA256()
            for y in 0..<img.height {
                hash.update(bufferPointer: UnsafeRawBufferPointer(start: ptr + img.bytesPerRow * y, count: img.width))
            }
            return hash.finalize().map { String(format: "%02x", $0) }.joined()
        }
        let file = URL(fileURLWithPath: CommandLine.arguments[1])
        let root = file.deletingLastPathComponent()
        let raw = try Data(contentsOf: file)
        let first = "973a9ef092a826bac72b2f214ec54ad6b514aad31844cf9279115239b3d1ea0a"
        let last = "75589842ff650cf6a3ec54173b17c4400c9a4d21bcaae30fe7b90554d44114e3"
        let doc = try JBIG2PreviewDocument(url: file)
        let pdf = CGPDFDocument(CGDataProvider(data: try doc.pdf() as CFData)!)!
        check(doc.count == 3 && pdf.numberOfPages == 3, "Annex H Quick Look document has three pages")
        for n in 1...3 {
            let page = pdf.page(at: n)!
            let rect = page.getBoxRect(.mediaBox)
            let ctx = CGContext(data: nil, width: Int(rect.width), height: Int(rect.height), bitsPerComponent: 8,
                                bytesPerRow: 0, space: CGColorSpaceCreateDeviceGray(), bitmapInfo: 0)!
            ctx.drawPDFPage(page)
            check(pixels(ctx.makeImage()!) == (n == 3 ? last : first), "Exact pixels of page \(n)")
        }
        let thumbnailDoc = try JBIG2PreviewDocument(url: file, firstOnly: true)
        check(thumbnailDoc.count == 1 && (try? thumbnailDoc.image(maxDimension: 64)).map(pixels) == first,
              "Thumbnail retains only the first page with exact pixels")
        let thumb = try thumbnailDoc.image(maxDimension: 32)
        check(thumb.width == 32 && thumb.height == 28, "Finder thumbnail preserves aspect ratio")
        let alias = root.appendingPathComponent("测试 1.JB2")
        var single = Data(raw[..<400]) + raw[849...]
        single[12] = 1
        try single.write(to: alias)
        func matches(_ url: URL) throws -> Bool {
            let one = try JBIG2PreviewDocument(url: url)
            return try one.count == 1 && pixels(one.image(maxDimension: 4096)) == first
        }
        check(try matches(alias), "Standalone page, uppercase suffix, Unicode path")
        var headers = Data(single[..<13]), payload = Data()
        headers[8] = 0
        var offset = 13
        // In this fixture IDs and page numbers fit in a byte and reference lists are short.
        while offset < single.count {
            let end = offset + 11 + Int(single[offset + 5] >> 5)
            let length = single[(end - 4)..<end].reduce(0) { ($0 << 8) | Int($1) }
            headers.append(single[offset..<end])
            payload.append(single[end..<(end + length)])
            offset = end + length
        }
        try (headers + payload).write(to: alias)
        check(try matches(alias), "Random-access segment order")
        let embedded = root.appendingPathComponent("scan.jb2e")
        try raw[13..<400].write(to: embedded)
        check(try matches(embedded), "Self-contained embedded image")
        try raw[48..<400].write(to: embedded)
        check((try? JBIG2PreviewDocument(url: embedded)) == nil, "Missing global dictionary fails cleanly")
        try raw[13..<48].write(to: root.appendingPathComponent("scan.jb2g"))
        check(try matches(embedded), "Shared dictionary when readable")
        var oversized = single
        oversized[59] = 0x7f
        for (label, data) in [("Truncated header", Data(raw.prefix(11))), ("Missing pages", Data(raw.prefix(400))),
                              ("Oversized page", oversized), ("Invalid file", Data("invalid".utf8))] {
            try data.write(to: alias)
            check((try? JBIG2PreviewDocument(url: alias)) == nil, label + " rejected")
        }
        check(try Data(contentsOf: file) == raw, "Original file unchanged")
        print("PASS: \(count) Quick Look checks")
    }
}
