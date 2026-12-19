// cursor_ios.SpendLimitSheet / Body 0x4ba00d4 / getter 0x100d093dc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected316 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("SpendLimitSheet.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        AnyView(n9(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "spendLimit.close") } })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n21(c)
            n25(c)
            n26(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n14(c)
            n20(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n17(c)
            n19(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("SpendLimitSlider", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n23(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).fixedSize())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview316: PreviewProvider {
    static var previews: some View {
        Projection().start("SpendLimitSheet")
    }
}
#endif
