// PullRequestReview.PotentialIssuesSheet / Body 0x4c493f2 / getter 0x1017795dc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected443 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).background(Color("BgElevated")))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Group {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("PotentialIssuesSheet.9", false) ? n10(c) : n13(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("DiscussionDaySectionsList", slots: [])
    }
}

#if DEBUG
struct BodyPreview443: PreviewProvider {
    static var previews: some View {
        Projection().start("PotentialIssuesSheet")
    }
}
#endif
