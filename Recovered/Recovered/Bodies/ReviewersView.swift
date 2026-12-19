// PullRequestReview.ReviewersView / Body 0x4c5d804 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected460 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "reviewers.sheet.close") } })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Group {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ReviewersView.7", true) ? n8(c) : n12(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).background(Color("BgElevated")))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ReviewerList", slots: [])
    }
}

#if DEBUG
struct BodyPreview460: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewersView")
    }
}
#endif
