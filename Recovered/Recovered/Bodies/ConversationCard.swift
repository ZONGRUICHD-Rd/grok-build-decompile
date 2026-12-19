// cursor_ios.ConversationCard / Body 0x4b56c00 / getter 0x100afb534 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected222 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n6(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ConversationCard.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("CardToolbar", slots: [n4(c), n5(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("CardToolbarTitle", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ConversationCard.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview222: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationCard")
    }
}
#endif
