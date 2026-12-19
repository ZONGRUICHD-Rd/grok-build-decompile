// cursor_ios.RemoteControlEnableContent / Body 0x4b9061a / getter 0x100c9bc40 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected305 {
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
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n7(c)
            n8(c)
            n10(c)
            n12(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("RemoteControlEnableContent.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.candidate("Turn on My Machines for yourself?", "Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Turn on My Machines?", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).fixedSize())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.candidate("Allow Personal Machines for your team?", "Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("RemoteControlEnableContent.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.candidate("Something went wrong.", "Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview305: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlEnableContent")
    }
}
#endif
