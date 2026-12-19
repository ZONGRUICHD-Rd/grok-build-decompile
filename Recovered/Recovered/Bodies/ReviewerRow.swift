// PullRequestReview.ReviewerRow / Body 0x4c5da24 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected463 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ReviewerRow.2", true) ? n3(c) : n7(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).buttonStyle(.plain))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(NavigationLink { n6(c) } label: { n5(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ReviewerCommentsView", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview463: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerRow")
    }
}
#endif
