// Billing.LegacyIAPManagementView / Body 0x4c2587a / getter 0x1010947e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected394 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("LegacyIAPManagementView.2", false) ? n3(c) : n4(c)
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
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "iap.legacyManagement.close") } })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n15(c)
            n17(c)
            n21(c)
            n24(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("Restore Purchases", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("LegacyIAPManagementView.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Restore Purchases", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Manage in App Store", slots: []) : c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview394: PreviewProvider {
    static var previews: some View {
        Projection().start("LegacyIAPManagementView")
    }
}
#endif
