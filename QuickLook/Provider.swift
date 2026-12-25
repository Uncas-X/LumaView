// SPDX-License-Identifier: AGPL-3.0-or-later
import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

#if THUMBNAIL
import QuickLookThumbnailing

final class ThumbnailProvider: QLThumbnailProvider {
    override func provideThumbnail(for request: QLFileThumbnailRequest,
                                   _ handler: @escaping (QLThumbnailReply?, Error?) -> Void) {
        let url = request.fileURL, bounds = request.maximumSize, scale = request.scale
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                let document = try JBIG2PreviewDocument(url: url, firstOnly: true)
                let pixels = Int(ceil(min(2048, max(bounds.width, bounds.height) * scale)))
                let image = try document.image(maxDimension: pixels)
                let ratio = min(bounds.width / CGFloat(image.width), bounds.height / CGFloat(image.height))
                let size = CGSize(width: max(1, CGFloat(image.width) * ratio), height: max(1, CGFloat(image.height) * ratio))
                handler(QLThumbnailReply(contextSize: size, drawing: { context in
                    context.interpolationQuality = .high
                    context.draw(image, in: CGRect(origin: .zero, size: size))
                    return true
                }), nil)
            } catch { handler(nil, error) }
        }
    }
}
#else
import Quartz

final class PreviewProvider: QLPreviewProvider, QLPreviewingController {
    func providePreview(for request: QLFilePreviewRequest) async throws -> QLPreviewReply {
        let document = try JBIG2PreviewDocument(url: request.fileURL)
        if document.count == 1 {
            return QLPreviewReply(dataOfContentType: .png, contentSize: .zero) { _ in
                let image = try document.image(maxDimension: 6144)
                let data = NSMutableData()
                guard let target = CGImageDestinationCreateWithData(data, UTType.png.identifier as CFString, 1, nil)
                else { throw CocoaError(.fileReadCorruptFile) }
                CGImageDestinationAddImage(target, image, nil)
                guard CGImageDestinationFinalize(target) else { throw CocoaError(.fileReadCorruptFile) }
                return data as Data
            }
        }
        return QLPreviewReply(dataOfContentType: .pdf, contentSize: .zero) { _ in try document.pdf() }
    }
}
#endif
