// cursor_ios.RemoteControlAuthorizationPage / Body 0x4ae7cd0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected31 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("RemoteControlPairingHero", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.3", true) ? n4(c) : n19(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.4", false) ? n5(c) : n12(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.5", false) ? n6(c) : n9(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.12", true) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("RemoteControlTrustPendingView", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("RemoteControlAuthorizationPage.19", true) ? n20(c) : n23(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview31: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlAuthorizationPage")
    }
}
#endif
