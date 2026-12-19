// PullRequestReview.DiscussionTopLevelCommentRow / Body 0x4c45898 / getter 0x101738638 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected434 {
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
struct BodyPreview434: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionTopLevelCommentRow")
    }
}
#endif
