// PullRequestReview.MissingDiffBody / Body 0x4c4d59e / getter 0x1017befac / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected453 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(height: 80.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n4(c)
            n5(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MissingDiffBody.5", true) ? n6(c) : n7(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Loading diff", "Text")
    }
}

#if DEBUG
struct BodyPreview453: PreviewProvider {
    static var previews: some View {
        Projection().start("MissingDiffBody")
    }
}
#endif
