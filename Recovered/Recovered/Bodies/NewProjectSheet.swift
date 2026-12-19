// cursor_ios.NewProjectSheet / Body 0x4b0f3a6 / getter 0x100904b84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected83 {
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
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "newProject.close") } })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n19(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n23(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityHero", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n24(c)
            n28(c)
            n33(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).buttonStyle(.plain))
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n27(c) }.disabled(true))
    }
    static func n27(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Workspace", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("NewProjectSheet.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).buttonStyle(.plain))
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n32(c) }.disabled(true))
    }
    static func n32(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Branch", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).buttonStyle(.plain))
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n36(c) }.disabled(true))
    }
    static func n36(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Model", slots: []) : c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview83: PreviewProvider {
    static var previews: some View {
        Projection().start("NewProjectSheet")
    }
}
#endif
