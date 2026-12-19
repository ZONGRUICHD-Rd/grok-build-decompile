// PullRequestReview.PotentialIssuesBadge / Body 0x4c63510 / getter 0x101827c00 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected473 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n11(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n8(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("PotentialIssuesBadge.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview473: PreviewProvider {
    static var previews: some View {
        Projection().start("PotentialIssuesBadge")
    }
}
#endif
