// cursor_ios.ReplyCopyButton / Body 0x4b272fe / getter 0x1009f26a0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected147 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("CursorIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview147: PreviewProvider {
    static var previews: some View {
        Projection().start("ReplyCopyButton")
    }
}
#endif
