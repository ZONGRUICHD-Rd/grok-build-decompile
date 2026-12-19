// cursor_ios.InboxProjectsSection / Body 0x4b0999c / getter 0x1008f7e68 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected82 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n43(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n23(c)
        })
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
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).buttonStyle(.plain))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n16(c)
            n19(c)
            n22(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n25(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.25", true) ? n26(c) : n38(c)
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
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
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
        AnyView(n36(c).buttonStyle(.plain))
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n37(c) }.disabled(true))
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(Group {
            n45(c)
            n103(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n46(c) })
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Group {
            n47(c)
            n78(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(n53(c).padding())
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).padding())
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n56(c)
            n69(c)
        })
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).buttonStyle(.plain))
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n60(c) }.disabled(true))
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n62(c)
            n65(c)
            n68(c)
        })
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.69", true) ? n70(c) : AnyView(EmptyView())
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).buttonStyle(.plain))
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Menu { n77(c) } label: { n73(c) })
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n77(_ c: Projection) -> AnyView {
        c.render("ProjectSectionHeaderContextMenu", slots: [])
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.78", true) ? n79(c) : AnyView(EmptyView())
    }
    static func n79(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.79", false) ? n80(c) : n90(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.80", true) ? n81(c) : AnyView(EmptyView())
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(n87(c).padding())
    }
    static func n87(_ c: Projection) -> AnyView {
        AnyView(n88(c).padding())
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n90(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n91(c) })
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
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
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        n99(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(n101(c).buttonStyle(.plain))
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n102(c) }.disabled(true))
    }
    static func n102(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n103(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.103", true) ? n104(c) : AnyView(EmptyView())
    }
    static func n104(_ c: Projection) -> AnyView {
        AnyView(Group {
            n105(c)
            n122(c)
            n128(c)
            n141(c)
        })
    }
    static func n105(_ c: Projection) -> AnyView {
        n106(c)
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        n111(c)
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(n112(c).padding())
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(n113(c).padding())
    }
    static func n113(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n114(c)])
    }
    static func n114(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.114", true) ? n115(c) : AnyView(EmptyView())
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        AnyView(n117(c).buttonStyle(.plain))
    }
    static func n117(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n118(c) }.disabled(true))
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n122(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n123(c) })
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        n126(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        n127(c)
    }
    static func n127(_ c: Projection) -> AnyView {
        c.render("ProjectInviteRow", slots: [])
    }
    static func n128(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n129(c) })
    }
    static func n129(_ c: Projection) -> AnyView {
        n130(c)
    }
    static func n130(_ c: Projection) -> AnyView {
        n131(c)
    }
    static func n131(_ c: Projection) -> AnyView {
        n132(c)
    }
    static func n132(_ c: Projection) -> AnyView {
        n133(c)
    }
    static func n133(_ c: Projection) -> AnyView {
        n134(c)
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        AnyView(n139(c).buttonStyle(.plain))
    }
    static func n139(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n140(c) }.disabled(true))
    }
    static func n140(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n141(_ c: Projection) -> AnyView {
        c.first("InboxProjectsSection.141", true) ? n142(c) : AnyView(EmptyView())
    }
    static func n142(_ c: Projection) -> AnyView {
        n143(c)
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        n145(c)
    }
    static func n145(_ c: Projection) -> AnyView {
        n146(c)
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        n148(c)
    }
    static func n148(_ c: Projection) -> AnyView {
        AnyView(n149(c).buttonStyle(.plain))
    }
    static func n149(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n150(c) }.disabled(true))
    }
    static func n150(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview82: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxProjectsSection")
    }
}
#endif
