// CursorUI.StatusPill / Body 0x4c89a80 / getter 0x101b30660 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected597 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).background { n4(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n6(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("StatusPill.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
}

#if DEBUG
struct BodyPreview597: PreviewProvider {
    static var previews: some View {
        Projection().start("StatusPill")
    }
}
#endif
