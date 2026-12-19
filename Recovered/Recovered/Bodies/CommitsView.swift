// PullRequestReview.CommitsView / Body 0x4c43054 / getter 0x10170de30 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected414 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("CommitsView.2", true) ? n3(c) : n8(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("CommitsView.3", true) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("DiscussionDaySectionsList", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview414: PreviewProvider {
    static var previews: some View {
        Projection().start("CommitsView")
    }
}
#endif
