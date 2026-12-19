// PullRequestReview.DiscussionManagedActionButtons / Body 0x4c444f0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected421 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n1(c)
            n4(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("DiscussionManagedActionButtons.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Open Chat", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("DiscussionManagedActionButtons.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "View Automation", slots: []) : c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview421: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionManagedActionButtons")
    }
}
#endif
