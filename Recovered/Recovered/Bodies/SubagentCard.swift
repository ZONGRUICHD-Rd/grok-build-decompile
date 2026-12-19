// cursor_ios.SubagentCard / Body 0x4b445f0 / getter 0x100a9fac0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected198 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("SubagentCard.0", true) ? n1(c) : n12(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).buttonStyle(.plain))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n5(c) }.disabled(true))
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n7(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Group {
            n8(c)
            n9(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("SubagentListRow", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("SubagentCard.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n13(c)])
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n14(c) })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Group {
            n15(c)
            n16(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("SubagentListRow", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("SubagentCard.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview198: PreviewProvider {
    static var previews: some View {
        Projection().start("SubagentCard")
    }
}
#endif
