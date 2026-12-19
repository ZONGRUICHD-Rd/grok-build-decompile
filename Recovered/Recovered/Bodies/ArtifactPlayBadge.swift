// ArtifactMedia.ArtifactPlayBadge / Body 0x4b27fd2 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected507 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview507: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactPlayBadge")
    }
}
#endif
