// PullRequestReview.PotentialIssuesRow / Body 0x4c63788 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected470 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("PotentialIssuesBadge", slots: [])
    }
}

#if DEBUG
struct BodyPreview470: PreviewProvider {
    static var previews: some View {
        Projection().start("PotentialIssuesRow")
    }
}
#endif
