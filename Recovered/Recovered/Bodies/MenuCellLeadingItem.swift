// CursorUI.MenuCellLeadingItem / Body 0x4c86592 / getter 0x101b0dd68 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected571 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MenuCellLeadingItem.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("MenuCellLeadingItem.1", true) ? n2(c) : n5(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MenuCellLeadingItem.2", true) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MenuIconDecoration", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityIcon", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MenuCellLeadingItem.5", true) ? n6(c) : n9(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("MenuCellLeadingImage", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview571: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellLeadingItem")
    }
}
#endif
