// CursorUI.MotionAwareProgressView / Body 0x4c81144 / getter 0x101ac6f10 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected529 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MotionAwareProgressView.0", true) ? n1(c) : n8(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("MotionAwareProgressView.1", true) ? n2(c) : n5(c)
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
}

#if DEBUG
struct BodyPreview529: PreviewProvider {
    static var previews: some View {
        Projection().start("MotionAwareProgressView")
    }
}
#endif
