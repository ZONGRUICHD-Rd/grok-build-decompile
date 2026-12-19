// cursor_ios.ConversationCardOverflowRow / Body 0x4b56ba0 / getter 0x100afc1b0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected221 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ConversationCardOverflowRow.0", true) ? n1(c) : n12(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ConversationCardOverflowRow.2", true) ? n3(c) : n8(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).buttonStyle(.plain))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n11(c) }.disabled(true))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview221: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationCardOverflowRow")
    }
}
#endif
