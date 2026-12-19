// PullRequestReview.ReviewDiffCard / Body 0x4c4d2aa / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected451 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("FileCardHeader", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ReviewDiffCard.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ReviewDiffCard.5", true) ? n6(c) : n17(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ReviewDiffCard.6", false) ? n7(c) : n8(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("OversizedDiffBody", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ReviewDiffCard.8", true) ? n9(c) : n16(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).buttonStyle(.plain))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n11(c) }.disabled(true))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n14(c)
            n15(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("PierreDiffWebView", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MissingDiffBody", slots: [])
    }
}

#if DEBUG
struct BodyPreview451: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewDiffCard")
    }
}
#endif
