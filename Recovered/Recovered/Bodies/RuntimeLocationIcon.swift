// cursor_ios.RuntimeLocationIcon / Body 0x4b1b3e0 / getter 0x100964244 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected122 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("RuntimeLocationIcon.0", true) ? n1(c) : AnyView(EmptyView())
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
struct BodyPreview122: PreviewProvider {
    static var previews: some View {
        Projection().start("RuntimeLocationIcon")
    }
}
#endif
