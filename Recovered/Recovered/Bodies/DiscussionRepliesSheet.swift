// PullRequestReview.DiscussionRepliesSheet / Body 0x4c4564c / getter 0x1017285e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected424 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "review.discussion.replies.close") } })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).background(Color("BgElevated")))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(LazyVStack(alignment: .leading, spacing: 0.0) {
            n12(c)
            n16(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("DiscussionRepliesSheet.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentView", slots: [n14(c), n15(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n17(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentView", slots: [n18(c), n19(c)])
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview424: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionRepliesSheet")
    }
}
#endif
