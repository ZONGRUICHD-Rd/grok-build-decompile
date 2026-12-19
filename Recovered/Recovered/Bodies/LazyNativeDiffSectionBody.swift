// PullRequestReview.LazyNativeDiffSectionBody / Body 0x4c474fe / getter 0x10173ef00 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected437 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("LazyNativeDiffSectionBody.0", true) ? n1(c) : n3(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ReviewDiffBody", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview437: PreviewProvider {
    static var previews: some View {
        Projection().start("LazyNativeDiffSectionBody")
    }
}
#endif
