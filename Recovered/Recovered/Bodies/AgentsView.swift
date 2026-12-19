// cursor_ios.AgentsView / Body 0x4bf32f0 / getter 0x100ef7528 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected374 {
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
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).background { n140(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).overlay { n133(c) })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n14(c))
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("AcceptComposerImageDropsModifier", base: n15(c))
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
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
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
        n26(c)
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
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).background { n129(c) })
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n32(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).scrollIndicators(.hidden))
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
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).overlay { n115(c) })
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).background { n112(c) })
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).listStyle(.plain))
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(List {
            n45(c)
            n52(c)
            n59(c)
            n69(c)
            n81(c)
            n90(c)
            n98(c)
            n110(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("ViewTitle", slots: [n48(c)])
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("AgentsView.48", true) ? n49(c) : AnyView(EmptyView())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.candidate("Rename Agent", "Text")
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("AgentsView.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(n57(c).padding())
    }
    static func n57(_ c: Projection) -> AnyView {
        c.render("FilterPillBar", slots: [n58(c)])
    }
    static func n58(_ c: Projection) -> AnyView {
        c.placeholder("AgentListTab")
    }
    static func n59(_ c: Projection) -> AnyView {
        c.first("AgentsView.59", true) ? n60(c) : AnyView(EmptyView())
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("AgentsView.60", false) ? n61(c) : n62(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        AnyView(n66(c).padding())
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).padding())
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("AgentsView.69", true) ? n70(c) : AnyView(EmptyView())
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n75(c)
            n78(c)
        })
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n77(c)])
    }
    static func n77(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(n80(c).padding())
    }
    static func n80(_ c: Projection) -> AnyView {
        c.render("AgentTileRow", slots: [])
    }
    static func n81(_ c: Projection) -> AnyView {
        c.first("AgentsView.81", true) ? n82(c) : AnyView(EmptyView())
    }
    static func n82(_ c: Projection) -> AnyView {
        c.render("AgentSection", slots: [n83(c), n84(c)])
    }
    static func n83(_ c: Projection) -> AnyView {
        c.placeholder("AgentGroupRowData")
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.first("AgentsView.90", true) ? n91(c) : AnyView(EmptyView())
    }
    static func n91(_ c: Projection) -> AnyView {
        c.render("AgentSection", slots: [n92(c), n93(c)])
    }
    static func n92(_ c: Projection) -> AnyView {
        c.placeholder("PendingDraft")
    }
    static func n93(_ c: Projection) -> AnyView {
        n94(c)
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        n97(c)
    }
    static func n97(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n99(c) })
    }
    static func n99(_ c: Projection) -> AnyView {
        AnyView(Group {
            n100(c)
            n108(c)
        })
    }
    static func n100(_ c: Projection) -> AnyView {
        c.render("AgentSection", slots: [n101(c), n102(c)])
    }
    static func n101(_ c: Projection) -> AnyView {
        c.placeholder("AgentGroupRowData")
    }
    static func n102(_ c: Projection) -> AnyView {
        n103(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        n106(c)
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n108(_ c: Projection) -> AnyView {
        c.first("AgentsView.108", true) ? n109(c) : AnyView(EmptyView())
    }
    static func n109(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n110(_ c: Projection) -> AnyView {
        c.first("AgentsView.110", true) ? n111(c) : AnyView(EmptyView())
    }
    static func n111(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n112(_ c: Projection) -> AnyView {
        c.first("AgentsView.112", true) ? n113(c) : n114(c)
    }
    static func n113(_ c: Projection) -> AnyView {
        c.render("LivingDotsBackground", slots: [])
    }
    static func n114(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n115(_ c: Projection) -> AnyView {
        c.first("AgentsView.115", true) ? n116(c) : AnyView(EmptyView())
    }
    static func n116(_ c: Projection) -> AnyView {
        c.first("AgentsView.116", false) ? n117(c) : n119(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        AnyView(n118(c).padding())
    }
    static func n118(_ c: Projection) -> AnyView {
        c.render("ScmSetupEmptyState", slots: [])
    }
    static func n119(_ c: Projection) -> AnyView {
        c.first("AgentsView.119", false) ? n120(c) : n122(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        AnyView(n121(c).padding())
    }
    static func n121(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n122(_ c: Projection) -> AnyView {
        c.first("AgentsView.122", true) ? n123(c) : n128(c)
    }
    static func n123(_ c: Projection) -> AnyView {
        c.first("AgentsView.123", true) ? n124(c) : n126(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        AnyView(n125(c).padding())
    }
    static func n125(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n126(_ c: Projection) -> AnyView {
        AnyView(n127(c).padding())
    }
    static func n127(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n128(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n129(_ c: Projection) -> AnyView {
        n130(c)
    }
    static func n130(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n131(c)
        })
    }
    static func n131(_ c: Projection) -> AnyView {
        n132(c)
    }
    static func n132(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n133(_ c: Projection) -> AnyView {
        n134(c)
    }
    static func n134(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n135(c)
        })
    }
    static func n135(_ c: Projection) -> AnyView {
        c.first("AgentsView.135", true) ? n136(c) : AnyView(EmptyView())
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview374: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentsView")
    }
}
#endif
