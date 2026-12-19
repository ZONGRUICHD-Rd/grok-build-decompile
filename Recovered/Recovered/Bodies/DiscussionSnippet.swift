// PullRequestReview.DiscussionSnippet / Body 0x4c4661a / getter 0x101734298 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected432 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n4(c)
            n5(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("FileCardHeader", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("DiscussionSnippet.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("NativeDiffRenderer", slots: [])
    }
}

#if DEBUG
struct BodyPreview432: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionSnippet")
    }
}
#endif
