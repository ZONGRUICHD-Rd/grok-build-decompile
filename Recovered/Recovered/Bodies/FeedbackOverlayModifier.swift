// CursorUI.FeedbackOverlayModifier / Body 0x4c817b0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected536 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n2(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.base
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n8(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("FeedbackPill", slots: [])
    }
}

#if DEBUG
struct BodyPreview536: PreviewProvider {
    static var previews: some View {
        Projection().start("FeedbackOverlayModifier")
    }
}
#endif
