// PullRequestReview.MergeQueueChecksRow / Body 0x4c637b2 / getter 0x101827a24 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected472 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("MergeQueueChecksRow.1", true) ? n2(c) : n6(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MergeQueueChecksRow.2", true) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("SuccessCheckBadge", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).frame(width: 32.0, height: 32.0, alignment: .center))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("PotentialIssuesBadge", slots: [])
    }
}

#if DEBUG
struct BodyPreview472: PreviewProvider {
    static var previews: some View {
        Projection().start("MergeQueueChecksRow")
    }
}
#endif
