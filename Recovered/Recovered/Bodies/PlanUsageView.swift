// cursor_ios.PlanUsageView / Body 0x4ba8806 / getter 0x100d5ee54 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected324 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n5(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Group {
            n6(c)
            n11(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("PlanUsageView.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n8(c), n9(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Current plan", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("PlanUsageView.11", false) ? n12(c) : n19(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("PlanUsageView.12", true) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n14(c), n15(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n17(c), n18(c)])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Group {
            n20(c)
            n23(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n21(c), n22(c)])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("IncludedUsageRow", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("PlanUsageView.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n25(c), n26(c)])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "On-demand usage", slots: []) : c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview324: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanUsageView")
    }
}
#endif
