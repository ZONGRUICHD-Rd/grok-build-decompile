// cursor_ios.ArtifactGalleryView / Body 0x4b21a9e / getter 0x100ae5ac0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected213 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("MediaLightbox", slots: [])
    }
}

#if DEBUG
struct BodyPreview213: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactGalleryView")
    }
}
#endif
