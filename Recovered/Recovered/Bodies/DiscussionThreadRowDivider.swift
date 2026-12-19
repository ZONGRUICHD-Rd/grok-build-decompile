// PullRequestReview.DiscussionThreadRowDivider / Body 0x4c43724 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected417 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
            n6(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview417: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionThreadRowDivider")
    }
}
#endif
