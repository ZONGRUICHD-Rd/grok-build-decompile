// PullRequestReview.PierreDiffWebView / Body 0x4c48e0a / getter 0x1017703a0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected441 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("_PierreDiffBridge", slots: [])
    }
}

#if DEBUG
struct BodyPreview441: PreviewProvider {
    static var previews: some View {
        Projection().start("PierreDiffWebView")
    }
}
#endif
