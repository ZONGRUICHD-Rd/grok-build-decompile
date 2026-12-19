// cursor_ios.OsPickerSheet / Body 0x4b7931a / getter 0x100bb6cec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected278 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("OsPickerSheet.0", false) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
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
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "osPicker.close") } })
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
        c.first("OsPickerSheet.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Group {
            n14(c)
            n19(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("OsPickerSheet.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n16(c), n17(c)])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n20(c), n21(c)])
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n22(c) })
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n26(c) }.disabled(true))
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview278: PreviewProvider {
    static var previews: some View {
        Projection().start("OsPickerSheet")
    }
}
#endif
