// cursor_ios.PhotoSelectionActions / Body 0x4b9bf52 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected313 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n9(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("PhotoSelectionActions.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("PhotoSelectionActions.3", true) ? n4(c) : n7(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("PhotoSelectionActions.11", true) ? n12(c) : n14(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview313: PreviewProvider {
    static var previews: some View {
        Projection().start("PhotoSelectionActions")
    }
}
#endif
