// cursor_ios.ScmSetupEmptyState / Body 0x4c19702 / getter 0x100f7a154 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected383 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("BlockerActionPresenters", base: n1(c))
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
        AnyView(VStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ScmSetupIllustration", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n12(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CommunicationHeader", slots: [n9(c), n10(c)])
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ScmSetupEmptyState.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CommunicationDismissButton", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ScmSetupEmptyState.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview383: PreviewProvider {
    static var previews: some View {
        Projection().start("ScmSetupEmptyState")
    }
}
#endif
