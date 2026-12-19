// PullRequestReview.DiscussionDaySectionsList / Body 0x4c45af6 / getter 0x10172d114 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected427 {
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
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("DiscussionDayColumn", slots: [])
    }
}

#if DEBUG
struct BodyPreview427: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionDaySectionsList")
    }
}
#endif
