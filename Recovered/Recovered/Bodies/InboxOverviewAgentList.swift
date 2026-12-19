// cursor_ios.InboxOverviewAgentList / Body 0x4befe7e / getter 0x100eb9aa8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected371 {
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
        AnyView(n6(c).overlay { n42(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("AcceptComposerImageDropsModifier", base: n7(c))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n8(c))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).scrollIndicators(.hidden))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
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
        AnyView(n18(c).listStyle(.plain))
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(List {
            n19(c)
            n21(c)
            n29(c)
            n40(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("ViewTitle", slots: [n20(c)])
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("AgentSection", slots: [n23(c), n24(c)])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("AgentGroupRowData")
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n30(c) })
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Group {
            n31(c)
            n38(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("AgentSection", slots: [n32(c), n33(c)])
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("AgentGroupRowData")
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
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.38", true) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.40", true) ? n41(c) : AnyView(EmptyView())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.42", true) ? n43(c) : AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.43", true) ? n44(c) : n49(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.44", true) ? n45(c) : n48(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("InboxOverviewAgentList.45", true) ? n46(c) : n47(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n48(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview371: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxOverviewAgentList")
    }
}
#endif
