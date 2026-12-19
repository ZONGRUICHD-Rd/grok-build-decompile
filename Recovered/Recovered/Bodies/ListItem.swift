// CursorUI.ListItem / Body 0x4c84fce / getter 0x101aff71c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected564 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding(.vertical, 14.0))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n16(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
            n7(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ListItem.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n12(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ListItem.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ListItem.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n18(c)
            n22(c)
            n24(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("ListItem.18", true) ? n19(c) : AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("ListItem.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("ListItem.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview564: PreviewProvider {
    static var previews: some View {
        Projection().start("ListItem")
    }
}
#endif
