// PullRequestReview.PullRequestReviewSheet / Body 0x4c4b52c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected446 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("PullRequestReviewSheet.1", false) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n14(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Group {
            n15(c)
            n22(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n16(c), n17(c)])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("PullRequestReviewKind")
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).buttonStyle(.plain))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n21(c) }.disabled(true))
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("PullRequestReviewSheet.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview446: PreviewProvider {
    static var previews: some View {
        Projection().start("PullRequestReviewSheet")
    }
}
#endif
