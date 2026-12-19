// PullRequestReview.ReviewerSummaryRow / Body 0x4c63744 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected468 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ReviewerSummaryRow.1", true) ? n2(c) : n5(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ReviewerSummaryRow.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ReviewerFacepile", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview468: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerSummaryRow")
    }
}
#endif
