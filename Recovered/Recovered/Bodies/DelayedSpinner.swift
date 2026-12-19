// CursorUI.DelayedSpinner / Body 0x4c811ae / getter 0x101ac7484 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected530 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DelayedSpinner.3", true) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview530: PreviewProvider {
    static var previews: some View {
        Projection().start("DelayedSpinner")
    }
}
#endif
