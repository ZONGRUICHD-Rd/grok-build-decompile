// cursor_ios.AgentDetailView / Body 0x4bf160a / getter 0x100ede778 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected373 {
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
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ConversationReadCursorObserver", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("SideChatStatusObserver", base: n13(c))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("ConversationStoreScenePhaseObserver", base: n14(c))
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
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).background { n22(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("AgentConversationView", slots: [n21(c)])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("IdentifiedArray")
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview373: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentDetailView")
    }
}
#endif
