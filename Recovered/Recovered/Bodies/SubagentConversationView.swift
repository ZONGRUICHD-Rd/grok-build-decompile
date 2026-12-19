// cursor_ios.SubagentConversationView / Body 0x4b461e0 / getter 0x100aa5ac4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected200 {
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
        AnyView(Group {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("SubagentConversationView.11", true) ? n12(c) : n21(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("SubagentConversationView.12", true) ? n13(c) : n18(c)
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
        c.render("AgentConversationView", slots: [n17(c)])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Swift.a")
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ChatLoadingPlaceholder", slots: [])
    }
}

#if DEBUG
struct BodyPreview200: PreviewProvider {
    static var previews: some View {
        Projection().start("SubagentConversationView")
    }
}
#endif
