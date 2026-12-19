// cursor_ios.RemoteControlNuxView / Body 0x4ae17e0 / getter 0x1002d895c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected18 {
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
        AnyView(NavigationStack {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).background { n12(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("RemoteControlNuxView.7", true) ? n8(c) : n11(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("RemoteControlNuxView.8", true) ? n9(c) : n10(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxWelcomeStep", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxNoComputerStep", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("LivingDotsBackground", slots: [])
    }
}

#if DEBUG
struct BodyPreview18: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlNuxView")
    }
}
#endif
