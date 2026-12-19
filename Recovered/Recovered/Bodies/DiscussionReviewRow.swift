// PullRequestReview.DiscussionReviewRow / Body 0x4c45898 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected425 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentView", slots: [n1(c), n2(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview425: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionReviewRow")
    }
}
#endif
