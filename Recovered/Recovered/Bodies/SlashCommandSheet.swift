// cursor_ios.SlashCommandSheet / Body 0x4b9e7a8 / getter 0x100d035c8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected315 {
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
        AnyView(NavigationStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "slashSheet.close") } })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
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
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { query in n15(c).searchable(text: query, prompt: Text(verbatim: "Skills, commands...")) })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).navigationTitle("Skills & Commands"))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).overlay { n54(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n19(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.19", false) ? n20(c) : n26(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.20", false) ? n21(c) : n22(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.26", false) ? n27(c) : n35(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n28(c), n29(c)])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("SlashCommand")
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
        c.first("SlashCommandSheet.32", true) ? n33(c) : n34(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Group {
            n36(c)
            n45(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n38(c), n39(c)])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("SlashCommand")
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).buttonStyle(.plain))
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n42(c) }.disabled(true))
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.42", true) ? n43(c) : n44(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n47(c), n48(c)])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.placeholder("SlashCommand")
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(n50(c).buttonStyle(.plain))
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n51(c) }.disabled(true))
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.51", true) ? n52(c) : n53(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.54", true) ? n55(c) : AnyView(EmptyView())
    }
    static func n55(_ c: Projection) -> AnyView {
        c.first("SlashCommandSheet.55", true) ? n56(c) : n59(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview315: PreviewProvider {
    static var previews: some View {
        Projection().start("SlashCommandSheet")
    }
}
#endif
