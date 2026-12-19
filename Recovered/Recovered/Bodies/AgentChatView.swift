// cursor_ios.AgentChatView / Body 0x4bc67f6 / getter 0x100e04bec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected363 {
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
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ConversationReadCursorObserver", base: n11(c))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("SideChatStatusObserver", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ConversationStoreScenePhaseObserver", base: n13(c))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).background { n20(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("AgentConversationView", slots: [n19(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("IdentifiedArray")
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview363: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentChatView")
    }
}
#endif
