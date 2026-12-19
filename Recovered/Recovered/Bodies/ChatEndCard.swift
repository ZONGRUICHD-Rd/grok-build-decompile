// cursor_ios.ChatEndCard / Body 0x4b1fa5e / getter 0x1009a7490 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected131 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ChatEndCard.0", true) ? n1(c) : n17(c)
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Group {
            n8(c)
            n15(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("ChatEndCard.9", true) ? n10(c) : n14(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).buttonStyle(.plain))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n13(c) }.disabled(true))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("ChatEndCard.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("ConversationCardOverflowRow", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n19(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Group {
            n20(c)
            n27(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n21(c) })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("ChatEndCard.21", true) ? n22(c) : n26(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).buttonStyle(.plain))
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n25(c) }.disabled(true))
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("ChatEndCard.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("ConversationCardOverflowRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview131: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatEndCard")
    }
}
#endif
