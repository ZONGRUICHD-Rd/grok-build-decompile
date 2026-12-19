// PullRequestReview.ReviewerList / Body 0x4c5d93e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected462 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n4(c), n5(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("PRReviewer")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ReviewerRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview462: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerList")
    }
}
#endif
