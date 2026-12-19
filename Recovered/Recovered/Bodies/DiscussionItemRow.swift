// PullRequestReview.DiscussionItemRow / Body 0x4c461d0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected430 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n14(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DiscussionItemRow.3", true) ? n4(c) : n13(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("DiscussionItemRow.4", true) ? n5(c) : n8(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("DiscussionItemRow.5", true) ? n6(c) : n7(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DiscussionTopLevelCommentRow", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("DiscussionThreadRow", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("DiscussionItemRow.8", true) ? n9(c) : n12(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("DiscussionReviewRow", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("DiscussionCommandeeredRow", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("DiscussionCommitRow", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("DiscussionItemRow.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview430: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionItemRow")
    }
}
#endif
