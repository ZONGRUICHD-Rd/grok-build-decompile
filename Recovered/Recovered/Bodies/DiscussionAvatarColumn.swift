// PullRequestReview.DiscussionAvatarColumn / Body 0x4c436c2 / getter 0x10171a860 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected418 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("OverlayedAvatar", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("DiscussionAvatarColumn.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview418: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionAvatarColumn")
    }
}
#endif
