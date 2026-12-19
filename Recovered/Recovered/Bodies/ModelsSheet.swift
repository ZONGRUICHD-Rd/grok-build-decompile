// cursor_ios.ModelsSheet / Body 0x4b8a1ae / getter 0x100c5b418 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected295 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ModelsSheet.2", false) ? n3(c) : n4(c)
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
        AnyView(n10(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "modelsSheet.close") } })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).navigationTitle("Model"))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { query in c.withQuery(query.wrappedValue) { c in n15(c).searchable(text: query, prompt: Text(verbatim: "Models...")) } })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n16(c)])
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Group {
            n17(c)
            n26(c)
            n32(c)
            n38(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        (c.query.isEmpty || "Auto".localizedCaseInsensitiveContains(c.query)) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n19(c), n20(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("ActiveRow")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ModelsSheet.20", false) ? n21(c) : n24(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("RemoveFromPickerMenu", base: n22(c))
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: "Auto", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("ModelsSheet.26", false) ? n27(c) : AnyView(EmptyView())
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n28(c), n29(c)])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("Model")
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("RemoveFromPickerMenu", base: n30(c))
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("ModelsSheet.32", false) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n34(c), n35(c)])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("Model")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("RemoveFromPickerMenu", base: n36(c))
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        !(c.query.isEmpty || "Auto".localizedCaseInsensitiveContains(c.query)) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("ModelsSheet.39", true) ? n40(c) : n43(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", title: "No models match \"" + c.query + "\".")
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", title: "No models match \"" + c.query + "\".")
    }
}

#if DEBUG
struct BodyPreview295: PreviewProvider {
    static var previews: some View {
        Projection().start("ModelsSheet")
    }
}
#endif
