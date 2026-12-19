// PullRequestReview.ReviewerCommentCount / Body 0x4c5dbc0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected464 {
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
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0)))
    }
}

#if DEBUG
struct BodyPreview464: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewerCommentCount")
    }
}
#endif
