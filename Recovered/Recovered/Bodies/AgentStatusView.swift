// cursor_ios.AgentStatusView / Body 0x4b02d52 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected65 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n24(c)
            n26(c)
            n28(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.6", true) ? n7(c) : n15(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.7", true) ? n8(c) : n14(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Group {
            n9(c)
            n10(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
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
        c.render("ShinyText", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("PlanReadyLabel", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.15", true) ? n16(c) : n22(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Group {
            n17(c)
            n18(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.26", true) ? n27(c) : AnyView(EmptyView())
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(Group {
            n30(c)
            n32(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("AgentStatusView.30", true) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview65: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentStatusView")
    }
}
#endif
