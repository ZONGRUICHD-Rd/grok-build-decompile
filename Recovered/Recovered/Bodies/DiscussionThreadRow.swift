// PullRequestReview.DiscussionThreadRow / Body 0x4c4684c / getter 0x101735d18 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected433 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("DiscussionThreadRow.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentView", slots: [n3(c), n12(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DiscussionThreadRow.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("DiscussionSnippet", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n9(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.candidate("Reply", "Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("DiscussionThreadRow.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).buttonStyle(.plain))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("Replies", "Text")
    }
}

#if DEBUG
struct BodyPreview433: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionThreadRow")
    }
}
#endif
