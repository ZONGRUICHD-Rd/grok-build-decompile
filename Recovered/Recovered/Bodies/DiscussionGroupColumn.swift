// PullRequestReview.DiscussionGroupColumn / Body 0x4c45ffc / getter 0x10172ff70 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected429 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DiscussionGroupColumn.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("DiscussionItemRow", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n6(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DiscussionItemRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview429: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionGroupColumn")
    }
}
#endif
