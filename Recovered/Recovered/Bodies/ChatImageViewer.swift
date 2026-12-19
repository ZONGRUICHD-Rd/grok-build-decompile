// cursor_ios.ChatImageViewer / Body 0x4b21a9e / getter 0x100af7938 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected218 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("MediaLightbox", slots: [])
    }
}

#if DEBUG
struct BodyPreview218: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatImageViewer")
    }
}
#endif
