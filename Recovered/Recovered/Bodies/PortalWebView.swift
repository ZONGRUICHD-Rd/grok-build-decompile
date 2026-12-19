// AuthenticatedWebView.PortalWebView / Body 0x4c1d5fc / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected388 {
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
        AnyView(ZStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("PortalWebViewRepresentable", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("PortalWebView.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("PortalWebView.7", true) ? n8(c) : n13(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("PortalWebView.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
}

#if DEBUG
struct BodyPreview388: PreviewProvider {
    static var previews: some View {
        Projection().start("PortalWebView")
    }
}
#endif
