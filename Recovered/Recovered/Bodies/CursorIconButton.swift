// CursorUI.CursorIconButton / Body 0x4c804fe / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected525 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("CursorIconButton.0", true) ? n1(c) : n12(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Group {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("CursorIconButton.8", true) ? n9(c) : n10(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Group {
            n18(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("CursorIconButton.18", true) ? n19(c) : n20(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview525: PreviewProvider {
    static var previews: some View {
        Projection().start("CursorIconButton")
    }
}
#endif
