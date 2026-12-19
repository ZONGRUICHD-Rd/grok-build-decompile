// PullRequestReview.DiscussionCommandeeredRow / Body 0x4c46494 / getter 0x101730fdc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected431 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("DiscussionAvatarColumn", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).fixedSize())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview431: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionCommandeeredRow")
    }
}
#endif
