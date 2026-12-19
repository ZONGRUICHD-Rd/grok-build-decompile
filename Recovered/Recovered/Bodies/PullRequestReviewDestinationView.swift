// PullRequestReview.PullRequestReviewDestinationView / Body 0x4c4aac6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected445 {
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
        c.render("ReviewView", slots: [])
    }
}

#if DEBUG
struct BodyPreview445: PreviewProvider {
    static var previews: some View {
        Projection().start("PullRequestReviewDestinationView")
    }
}
#endif
