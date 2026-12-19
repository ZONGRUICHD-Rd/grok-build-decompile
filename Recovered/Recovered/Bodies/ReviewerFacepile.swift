// PullRequestReview.ReviewerFacepile / Body 0x4c5d3cc / getter 0x1017fe14c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected459 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("Pile", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
            n4(c)
            n10(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n5(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).background { n8(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ReviewerFacepile.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).background { n16(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).overlay { n15(c) })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview459: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerFacepile")
    }
}
#endif
