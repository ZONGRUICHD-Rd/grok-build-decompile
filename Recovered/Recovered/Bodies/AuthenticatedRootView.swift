// cursor_ios.AuthenticatedRootView / Body 0x4ad6316 / getter 0x1000a3d74 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected5 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).overlay { n18(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("AuthenticatedRootView.11", true) ? n12(c) : n17(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("AuthenticatedRootView.12", true) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("ContentView", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("TeamResolutionLoadingView", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("AuthenticationView", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("AuthenticatedRootView.18", true) ? n19(c) : AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("TeamSwitchingOverlay", slots: [])
    }
}

#if DEBUG
struct BodyPreview5: PreviewProvider {
    static var previews: some View {
        Projection().start("AuthenticatedRootView")
    }
}
#endif
