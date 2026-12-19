// PullRequestReview.ReviewDiffBody / Body 0x4c4d6fe / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected452 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ReviewDiffBody.0", true) ? n1(c) : n15(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ReviewDiffBody.1", false) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("OversizedDiffBody", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("ReviewDiffBody.3", true) ? n4(c) : n14(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ReviewDiffBody.4", true) ? n5(c) : n12(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("NativeDiffRenderer", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("PierreDiffWebView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MissingDiffBody", slots: [])
    }
}

#if DEBUG
struct BodyPreview452: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewDiffBody")
    }
}
#endif
