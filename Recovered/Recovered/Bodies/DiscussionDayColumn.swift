// PullRequestReview.DiscussionDayColumn / Body 0x4c45c26 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected428 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("DiscussionDayColumn.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("DiscussionDayHeader", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DiscussionDayColumn.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n7(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("DiscussionGroupColumn", slots: [])
    }
}

#if DEBUG
struct BodyPreview428: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionDayColumn")
    }
}
#endif
