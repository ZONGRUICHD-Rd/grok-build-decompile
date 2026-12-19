// PullRequestReview.DiscussionCommitRow / Body 0x4c44704 / getter 0x10172554c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected422 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("DiscussionAvatarColumn", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n7(c)
            n9(c)
            n11(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentHeader", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).fixedSize())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "(no message)"))
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("DiscussionCommitRow.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("DiscussionCommitRow.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("DiscussionThreadRowDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview422: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionCommitRow")
    }
}
#endif
