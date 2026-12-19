// PullRequestReview.SuccessCheckBadge / Body 0x4c633a6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected476 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
}

#if DEBUG
struct BodyPreview476: PreviewProvider {
    static var previews: some View {
        Projection().start("SuccessCheckBadge")
    }
}
#endif
