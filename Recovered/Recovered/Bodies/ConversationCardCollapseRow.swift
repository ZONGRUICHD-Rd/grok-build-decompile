// cursor_ios.ConversationCardCollapseRow / Body 0x4b56d70 / getter 0x100afc9f8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected223 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ConversationCardCollapseRow.1", true) ? n2(c) : n7(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).buttonStyle(.plain))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).buttonStyle(.plain))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n10(c) }.disabled(true))
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview223: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationCardCollapseRow")
    }
}
#endif
