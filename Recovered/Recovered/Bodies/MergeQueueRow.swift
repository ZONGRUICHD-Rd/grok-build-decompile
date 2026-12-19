// PullRequestReview.MergeQueueRow / Body 0x4c63788 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected471 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("PotentialIssuesBadge", slots: [])
    }
}

#if DEBUG
struct BodyPreview471: PreviewProvider {
    static var previews: some View {
        Projection().start("MergeQueueRow")
    }
}
#endif
