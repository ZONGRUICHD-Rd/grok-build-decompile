// PullRequestReview.CompactReadyRow / Body 0x4c63664 / getter 0x101825fd8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected466 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n13(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("CompactReadyRow.3", true) ? n4(c) : n11(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("CompactReadyRow.4", true) ? n5(c) : n10(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ReviewerFacepile", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).background { n8(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("SuccessCheckBadge", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("SuccessCheckBadge", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ReviewerFacepile", slots: [n12(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview466: PreviewProvider {
    static var previews: some View {
        Projection().start("CompactReadyRow")
    }
}
#endif
