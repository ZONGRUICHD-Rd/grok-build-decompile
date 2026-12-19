// cursor_ios.McpAuthCard / Body 0x4b32266 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected163 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("McpAuthCard.3", true) ? n4(c) : n18(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n5(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n11(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("McpAuthCard.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).fixedSize())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Enables the agent to use custom tools and third-party integrations.", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("McpAuthCard.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n16(c)
            n17(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n19(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview163: PreviewProvider {
    static var previews: some View {
        Projection().start("McpAuthCard")
    }
}
#endif
