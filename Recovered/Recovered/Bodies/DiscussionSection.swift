// PullRequestReview.DiscussionSection / Body 0x4c45a8c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected426 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("DiscussionSection.0", false) ? n1(c) : n7(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n6(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("DiscussionSection.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DiscussionDaySectionsList", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("DiscussionSection.7", true) ? n8(c) : n15(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("DiscussionSection.8", true) ? n9(c) : n12(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview426: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionSection")
    }
}
#endif
