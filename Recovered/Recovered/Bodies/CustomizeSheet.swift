// cursor_ios.CustomizeSheet / Body 0x4b07980 / getter 0x1008e4a84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected78 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n3(c)
        })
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
        AnyView(n7(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "customize.close") } })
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
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n12(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Group {
            n13(c)
            n20(c)
            n26(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n14(c), n15(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("GroupingSectionRow")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("CustomizeSheet.15", true) ? n16(c) : n19(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("CustomizeSheet.16", true) ? n17(c) : n18(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Group by", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Ordering", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Tabs", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n21(c), n22(c)])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("FilterRow")
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).buttonStyle(.plain))
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(NavigationLink(destination: EmptyView()) { n25(c) }.disabled(true))
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n27(c), n28(c)])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("MetadataToggleRow")
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview78: PreviewProvider {
    static var previews: some View {
        Projection().start("CustomizeSheet")
    }
}
#endif
