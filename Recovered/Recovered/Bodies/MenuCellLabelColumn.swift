// CursorUI.MenuCellLabelColumn / Body 0x4c865d8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected572 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n2(c)
            n10(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("MenuCellLabelRow", slots: [])
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MenuCellLabelColumn.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n4(c)
            n7(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("MenuCellLabelColumn.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MenuCellLabelColumn.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview572: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellLabelColumn")
    }
}
#endif
