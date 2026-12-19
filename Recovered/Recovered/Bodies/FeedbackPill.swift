// CursorUI.FeedbackPill / Body 0x4c81cfc / getter 0x101acfa84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected537 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("FeedbackPill.0", true) ? n1(c) : n6(c)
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
        c.render("FeedbackView", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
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
        c.render("FeedbackView", slots: [])
    }
}

#if DEBUG
struct BodyPreview537: PreviewProvider {
    static var previews: some View {
        Projection().start("FeedbackPill")
    }
}
#endif
