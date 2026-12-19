// cursor_ios.AssistantReplyRow / Body 0x4b257f6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected140 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n5(c)
            n9(c)
            n13(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).textSelection(.enabled))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("AssistantReplyRow.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        c.candidate("React", "Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("AssistantReplyRow.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("MessageReactionsRow", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("AssistantReplyRow.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n17(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("ReplyCopyButton", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("AssistantReplyRow.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("TurnEndedAtLabel", slots: [])
    }
}

#if DEBUG
struct BodyPreview140: PreviewProvider {
    static var previews: some View {
        Projection().start("AssistantReplyRow")
    }
}
#endif
