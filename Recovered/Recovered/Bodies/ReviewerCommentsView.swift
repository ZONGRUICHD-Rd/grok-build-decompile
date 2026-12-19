// PullRequestReview.ReviewerCommentsView / Body 0x4c5d8a2 / getter 0x101802a74 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected461 {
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
        AnyView(n4(c).background(Color("BgElevated")))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DiscussionDaySectionsList", slots: [])
    }
}

#if DEBUG
struct BodyPreview461: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerCommentsView")
    }
}
#endif
