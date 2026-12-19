// CursorUI.ProjectIdentityIcon / Body 0x4c89060 / getter 0x101b26abc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected587 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n5(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProjectIdentityIcon.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("WorkingDotsView", slots: [])
    }
}

#if DEBUG
struct BodyPreview587: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectIdentityIcon")
    }
}
#endif
