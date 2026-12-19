// cursor_ios.MCPServersView / Body 0x4b89b36 / getter 0x100c51ea8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected294 {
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
        c.render("MenuSections", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("MCPServersView.7", false) ? n8(c) : n15(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("MCPServersView.8", true) ? n9(c) : n12(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n10(c), n11(c)])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n13(c), n14(c)])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Group {
            n16(c)
            n19(c)
            n22(c)
            n25(c)
            n29(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n17(c), n18(c)])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n20(c), n21(c)])
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n23(c), n24(c)])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("MCPServersView.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.candidate("MCP Servers", "Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("MCPServersView.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n31(c), n32(c)])
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("MCPServerItem")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview294: PreviewProvider {
    static var previews: some View {
        Projection().start("MCPServersView")
    }
}
#endif
