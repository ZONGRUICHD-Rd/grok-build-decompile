// cursor_ios.RootView / Body 0x4ad57dc / getter 0x10009fd4c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected3 {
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
        AnyView(n10(c).background { n19(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("InAppSwitchPromptModifier", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Group {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("RootView.14", true) ? n15(c) : n18(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("RootView.15", true) ? n16(c) : n17(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("AppDisabledView", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("IntuneEnrollmentGateView", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("EnabledAppRootView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("WindowReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview3: PreviewProvider {
    static var previews: some View {
        Projection().start("RootView")
    }
}
#endif
