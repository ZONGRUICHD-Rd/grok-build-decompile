// cursor_ios.PullRequestsSheet / Body 0x4b8f43e / getter 0x100c8ad3c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected302 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("PullRequestsSheet.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n10(c)])
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
            n14(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n12(c), n13(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("PullRequestReviewItem")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("PullRequestMenuRow", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("PullRequestsSheet.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.candidate("Pull Requests", "Text")
    }
}

#if DEBUG
struct BodyPreview302: PreviewProvider {
    static var previews: some View {
        Projection().start("PullRequestsSheet")
    }
}
#endif
