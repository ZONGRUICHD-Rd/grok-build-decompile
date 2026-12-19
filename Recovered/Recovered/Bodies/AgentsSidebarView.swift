// cursor_ios.AgentsSidebarView / Body 0x4bc7d5e / getter 0x100e11f64 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected364 {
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
        AnyView(n5(c).safeAreaInset(edge: .bottom) { n380(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).scrollIndicators(.hidden))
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
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(List {
            n13(c)
            n28(c)
            n44(c)
            n61(c)
            n118(c)
            n190(c)
            n296(c)
            n333(c)
            n366(c)
            n368(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n15(c))
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n17(c) }.disabled(true))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n20(c)
            n23(c)
            n27(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n24(c))
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).fixedSize())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.candidate("Inbox", "Text")
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n31(c))
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n33(c) }.disabled(true))
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n36(c)
            n39(c)
            n43(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n40(c))
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).fixedSize())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.candidate("New Agent", "Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.44", true) ? n45(c) : AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n49(c))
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
        AnyView(HStack {
            n53(c)
            n56(c)
            n60(c)
        })
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n57(c))
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).fixedSize())
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.candidate("Collapsed", "Text")
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.61", true) ? n62(c) : AnyView(EmptyView())
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(Section {
            n63(c)
            n82(c)
        })
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).padding())
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(n73(c).padding())
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(n74(c).padding())
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n75(c)
            n78(c)
            n81(c)
        })
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        c.candidate("Expandedd", "Text")
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n81(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n82(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.82", true) ? n83(c) : AnyView(EmptyView())
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n84(c) })
    }
    static func n84(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.84", true) ? n85(c) : n115(c)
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
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n91(c))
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
        AnyView(HStack {
            n97(c)
            n99(c)
        })
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityIcon", slots: [])
    }
    static func n99(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.99", true) ? n100(c) : n107(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n101(c)
            n104(c)
        })
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(n102(c).fixedSize())
    }
    static func n102(_ c: Projection) -> AnyView {
        n103(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        c.candidate("Expanded", "Text")
    }
    static func n104(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.104", true) ? n105(c) : AnyView(EmptyView())
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(n106(c).fixedSize())
    }
    static func n106(_ c: Projection) -> AnyView {
        c.candidate("No Projects", "Text")
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(Group {
            n108(c)
            n111(c)
            n112(c)
        })
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n110(c))
    }
    static func n110(_ c: Projection) -> AnyView {
        c.candidate("Invited", "Text")
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n112(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.112", true) ? n113(c) : AnyView(EmptyView())
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        c.candidate("Decline Invite", "Text")
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n118(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n119(c) })
    }
    static func n119(_ c: Projection) -> AnyView {
        AnyView(Section {
            n120(c)
            n150(c)
        })
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        n122(c)
    }
    static func n122(_ c: Projection) -> AnyView {
        n123(c)
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        AnyView(n126(c).padding())
    }
    static func n126(_ c: Projection) -> AnyView {
        AnyView(n127(c).padding())
    }
    static func n127(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n128(c)
            n141(c)
        })
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
    }
    static func n129(_ c: Projection) -> AnyView {
        n130(c)
    }
    static func n130(_ c: Projection) -> AnyView {
        AnyView(n131(c).buttonStyle(.plain))
    }
    static func n131(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n132(c) }.disabled(true))
    }
    static func n132(_ c: Projection) -> AnyView {
        n133(c)
    }
    static func n133(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n134(c)
            n137(c)
            n140(c)
        })
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        c.candidate("Filters", "Text")
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n140(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n141(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.141", true) ? n142(c) : AnyView(EmptyView())
    }
    static func n142(_ c: Projection) -> AnyView {
        n143(c)
    }
    static func n143(_ c: Projection) -> AnyView {
        AnyView(n144(c).buttonStyle(.plain))
    }
    static func n144(_ c: Projection) -> AnyView {
        AnyView(Menu { n149(c) } label: { n145(c) })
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
        c.render("CursorIconView", slots: [])
    }
    static func n149(_ c: Projection) -> AnyView {
        c.render("ProjectSectionHeaderContextMenu", slots: [])
    }
    static func n150(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.150", true) ? n151(c) : AnyView(EmptyView())
    }
    static func n151(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.151", false) ? n152(c) : n159(c)
    }
    static func n152(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.152", true) ? n153(c) : AnyView(EmptyView())
    }
    static func n153(_ c: Projection) -> AnyView {
        n154(c)
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        n156(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        n157(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        n158(c)
    }
    static func n158(_ c: Projection) -> AnyView {
        c.candidate("Search", "Text")
    }
    static func n159(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n160(c) })
    }
    static func n160(_ c: Projection) -> AnyView {
        n161(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        n162(c)
    }
    static func n162(_ c: Projection) -> AnyView {
        n163(c)
    }
    static func n163(_ c: Projection) -> AnyView {
        n164(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n166(c))
    }
    static func n166(_ c: Projection) -> AnyView {
        n167(c)
    }
    static func n167(_ c: Projection) -> AnyView {
        n168(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        n170(c)
    }
    static func n170(_ c: Projection) -> AnyView {
        n171(c)
    }
    static func n171(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n172(c)
            n174(c)
        })
    }
    static func n172(_ c: Projection) -> AnyView {
        n173(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityIcon", slots: [])
    }
    static func n174(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.174", true) ? n175(c) : n182(c)
    }
    static func n175(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n176(c)
            n179(c)
        })
    }
    static func n176(_ c: Projection) -> AnyView {
        AnyView(n177(c).fixedSize())
    }
    static func n177(_ c: Projection) -> AnyView {
        n178(c)
    }
    static func n178(_ c: Projection) -> AnyView {
        c.candidate("New Project", "Text")
    }
    static func n179(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.179", true) ? n180(c) : AnyView(EmptyView())
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(n181(c).fixedSize())
    }
    static func n181(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n182(_ c: Projection) -> AnyView {
        AnyView(Group {
            n183(c)
            n186(c)
            n187(c)
        })
    }
    static func n183(_ c: Projection) -> AnyView {
        n184(c)
    }
    static func n184(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n185(c))
    }
    static func n185(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n186(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n187(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.187", true) ? n188(c) : AnyView(EmptyView())
    }
    static func n188(_ c: Projection) -> AnyView {
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n190(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.190", true) ? n191(c) : AnyView(EmptyView())
    }
    static func n191(_ c: Projection) -> AnyView {
        AnyView(Section {
            n192(c)
            n221(c)
        })
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        n194(c)
    }
    static func n194(_ c: Projection) -> AnyView {
        n195(c)
    }
    static func n195(_ c: Projection) -> AnyView {
        n196(c)
    }
    static func n196(_ c: Projection) -> AnyView {
        n197(c)
    }
    static func n197(_ c: Projection) -> AnyView {
        AnyView(n198(c).padding())
    }
    static func n198(_ c: Projection) -> AnyView {
        AnyView(n199(c).padding())
    }
    static func n199(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n200(c)
            n213(c)
        })
    }
    static func n200(_ c: Projection) -> AnyView {
        n201(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        AnyView(n203(c).buttonStyle(.plain))
    }
    static func n203(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n204(c) }.disabled(true))
    }
    static func n204(_ c: Projection) -> AnyView {
        n205(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n206(c)
            n209(c)
            n212(c)
        })
    }
    static func n206(_ c: Projection) -> AnyView {
        n207(c)
    }
    static func n207(_ c: Projection) -> AnyView {
        n208(c)
    }
    static func n208(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n209(_ c: Projection) -> AnyView {
        n210(c)
    }
    static func n210(_ c: Projection) -> AnyView {
        n211(c)
    }
    static func n211(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n212(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n213(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.213", true) ? n214(c) : AnyView(EmptyView())
    }
    static func n214(_ c: Projection) -> AnyView {
        n215(c)
    }
    static func n215(_ c: Projection) -> AnyView {
        AnyView(n216(c).buttonStyle(.plain))
    }
    static func n216(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n217(c) }.disabled(true))
    }
    static func n217(_ c: Projection) -> AnyView {
        n218(c)
    }
    static func n218(_ c: Projection) -> AnyView {
        n219(c)
    }
    static func n219(_ c: Projection) -> AnyView {
        n220(c)
    }
    static func n220(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n221(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.221", true) ? n222(c) : AnyView(EmptyView())
    }
    static func n222(_ c: Projection) -> AnyView {
        AnyView(Group {
            n223(c)
            n249(c)
            n280(c)
        })
    }
    static func n223(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n224(c) })
    }
    static func n224(_ c: Projection) -> AnyView {
        n225(c)
    }
    static func n225(_ c: Projection) -> AnyView {
        n226(c)
    }
    static func n226(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n227(c))
    }
    static func n227(_ c: Projection) -> AnyView {
        n228(c)
    }
    static func n228(_ c: Projection) -> AnyView {
        AnyView(n229(c).buttonStyle(.plain))
    }
    static func n229(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n230(c) }.disabled(true))
    }
    static func n230(_ c: Projection) -> AnyView {
        n231(c)
    }
    static func n231(_ c: Projection) -> AnyView {
        n232(c)
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n234(c)
            n237(c)
        })
    }
    static func n234(_ c: Projection) -> AnyView {
        n235(c)
    }
    static func n235(_ c: Projection) -> AnyView {
        n236(c)
    }
    static func n236(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n237(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.237", true) ? n238(c) : n243(c)
    }
    static func n238(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n239(c)
            n242(c)
        })
    }
    static func n239(_ c: Projection) -> AnyView {
        AnyView(n240(c).fixedSize())
    }
    static func n240(_ c: Projection) -> AnyView {
        n241(c)
    }
    static func n241(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n242(_ c: Projection) -> AnyView {
        c.render("ProjectInviteBadge", slots: [])
    }
    static func n243(_ c: Projection) -> AnyView {
        AnyView(Group {
            n244(c)
            n247(c)
            n248(c)
        })
    }
    static func n244(_ c: Projection) -> AnyView {
        n245(c)
    }
    static func n245(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n246(c))
    }
    static func n246(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n247(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n248(_ c: Projection) -> AnyView {
        c.render("ProjectInviteBadge", slots: [])
    }
    static func n249(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n250(c) })
    }
    static func n250(_ c: Projection) -> AnyView {
        n251(c)
    }
    static func n251(_ c: Projection) -> AnyView {
        n252(c)
    }
    static func n252(_ c: Projection) -> AnyView {
        n253(c)
    }
    static func n253(_ c: Projection) -> AnyView {
        n254(c)
    }
    static func n254(_ c: Projection) -> AnyView {
        n255(c)
    }
    static func n255(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n256(c))
    }
    static func n256(_ c: Projection) -> AnyView {
        n257(c)
    }
    static func n257(_ c: Projection) -> AnyView {
        n258(c)
    }
    static func n258(_ c: Projection) -> AnyView {
        n259(c)
    }
    static func n259(_ c: Projection) -> AnyView {
        n260(c)
    }
    static func n260(_ c: Projection) -> AnyView {
        n261(c)
    }
    static func n261(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n262(c)
            n264(c)
        })
    }
    static func n262(_ c: Projection) -> AnyView {
        n263(c)
    }
    static func n263(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityIcon", slots: [])
    }
    static func n264(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.264", true) ? n265(c) : n272(c)
    }
    static func n265(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n266(c)
            n269(c)
        })
    }
    static func n266(_ c: Projection) -> AnyView {
        AnyView(n267(c).fixedSize())
    }
    static func n267(_ c: Projection) -> AnyView {
        n268(c)
    }
    static func n268(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n269(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.269", true) ? n270(c) : AnyView(EmptyView())
    }
    static func n270(_ c: Projection) -> AnyView {
        AnyView(n271(c).fixedSize())
    }
    static func n271(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n272(_ c: Projection) -> AnyView {
        AnyView(Group {
            n273(c)
            n276(c)
            n277(c)
        })
    }
    static func n273(_ c: Projection) -> AnyView {
        n274(c)
    }
    static func n274(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n275(c))
    }
    static func n275(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n276(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n277(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.277", true) ? n278(c) : AnyView(EmptyView())
    }
    static func n278(_ c: Projection) -> AnyView {
        n279(c)
    }
    static func n279(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n280(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.280", true) ? n281(c) : AnyView(EmptyView())
    }
    static func n281(_ c: Projection) -> AnyView {
        n282(c)
    }
    static func n282(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n283(c))
    }
    static func n283(_ c: Projection) -> AnyView {
        n284(c)
    }
    static func n284(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n285(c) }.disabled(true))
    }
    static func n285(_ c: Projection) -> AnyView {
        n286(c)
    }
    static func n286(_ c: Projection) -> AnyView {
        n287(c)
    }
    static func n287(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n288(c)
            n291(c)
            n295(c)
        })
    }
    static func n288(_ c: Projection) -> AnyView {
        n289(c)
    }
    static func n289(_ c: Projection) -> AnyView {
        n290(c)
    }
    static func n290(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n291(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n292(c))
    }
    static func n292(_ c: Projection) -> AnyView {
        AnyView(n293(c).fixedSize())
    }
    static func n293(_ c: Projection) -> AnyView {
        n294(c)
    }
    static func n294(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n295(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n296(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.296", true) ? n297(c) : AnyView(EmptyView())
    }
    static func n297(_ c: Projection) -> AnyView {
        AnyView(Section {
            n298(c)
            n317(c)
        })
    }
    static func n298(_ c: Projection) -> AnyView {
        n299(c)
    }
    static func n299(_ c: Projection) -> AnyView {
        n300(c)
    }
    static func n300(_ c: Projection) -> AnyView {
        n301(c)
    }
    static func n301(_ c: Projection) -> AnyView {
        n302(c)
    }
    static func n302(_ c: Projection) -> AnyView {
        n303(c)
    }
    static func n303(_ c: Projection) -> AnyView {
        n304(c)
    }
    static func n304(_ c: Projection) -> AnyView {
        n305(c)
    }
    static func n305(_ c: Projection) -> AnyView {
        n306(c)
    }
    static func n306(_ c: Projection) -> AnyView {
        AnyView(n307(c).padding())
    }
    static func n307(_ c: Projection) -> AnyView {
        AnyView(n308(c).padding())
    }
    static func n308(_ c: Projection) -> AnyView {
        AnyView(n309(c).padding())
    }
    static func n309(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n310(c)
            n313(c)
            n316(c)
        })
    }
    static func n310(_ c: Projection) -> AnyView {
        n311(c)
    }
    static func n311(_ c: Projection) -> AnyView {
        n312(c)
    }
    static func n312(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n313(_ c: Projection) -> AnyView {
        n314(c)
    }
    static func n314(_ c: Projection) -> AnyView {
        n315(c)
    }
    static func n315(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n316(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n317(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.317", true) ? n318(c) : AnyView(EmptyView())
    }
    static func n318(_ c: Projection) -> AnyView {
        n319(c)
    }
    static func n319(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n320(c) })
    }
    static func n320(_ c: Projection) -> AnyView {
        n321(c)
    }
    static func n321(_ c: Projection) -> AnyView {
        n322(c)
    }
    static func n322(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n323(c))
    }
    static func n323(_ c: Projection) -> AnyView {
        n324(c)
    }
    static func n324(_ c: Projection) -> AnyView {
        n325(c)
    }
    static func n325(_ c: Projection) -> AnyView {
        n326(c)
    }
    static func n326(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n327(c)
            n328(c)
            n332(c)
        })
    }
    static func n327(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n328(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n329(c))
    }
    static func n329(_ c: Projection) -> AnyView {
        AnyView(n330(c).fixedSize())
    }
    static func n330(_ c: Projection) -> AnyView {
        n331(c)
    }
    static func n331(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n332(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n333(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.333", true) ? n334(c) : AnyView(EmptyView())
    }
    static func n334(_ c: Projection) -> AnyView {
        AnyView(Section {
            n335(c)
        })
    }
    static func n335(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n336(c) })
    }
    static func n336(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.336", true) ? n337(c) : n363(c)
    }
    static func n337(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.337", true) ? n338(c) : n357(c)
    }
    static func n338(_ c: Projection) -> AnyView {
        n339(c)
    }
    static func n339(_ c: Projection) -> AnyView {
        n340(c)
    }
    static func n340(_ c: Projection) -> AnyView {
        n341(c)
    }
    static func n341(_ c: Projection) -> AnyView {
        n342(c)
    }
    static func n342(_ c: Projection) -> AnyView {
        n343(c)
    }
    static func n343(_ c: Projection) -> AnyView {
        n344(c)
    }
    static func n344(_ c: Projection) -> AnyView {
        n345(c)
    }
    static func n345(_ c: Projection) -> AnyView {
        n346(c)
    }
    static func n346(_ c: Projection) -> AnyView {
        AnyView(n347(c).padding())
    }
    static func n347(_ c: Projection) -> AnyView {
        AnyView(n348(c).padding())
    }
    static func n348(_ c: Projection) -> AnyView {
        AnyView(n349(c).padding())
    }
    static func n349(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n350(c)
            n353(c)
            n356(c)
        })
    }
    static func n350(_ c: Projection) -> AnyView {
        n351(c)
    }
    static func n351(_ c: Projection) -> AnyView {
        n352(c)
    }
    static func n352(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n353(_ c: Projection) -> AnyView {
        n354(c)
    }
    static func n354(_ c: Projection) -> AnyView {
        n355(c)
    }
    static func n355(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n356(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n357(_ c: Projection) -> AnyView {
        n358(c)
    }
    static func n358(_ c: Projection) -> AnyView {
        n359(c)
    }
    static func n359(_ c: Projection) -> AnyView {
        n360(c)
    }
    static func n360(_ c: Projection) -> AnyView {
        n361(c)
    }
    static func n361(_ c: Projection) -> AnyView {
        n362(c)
    }
    static func n362(_ c: Projection) -> AnyView {
        c.render("AgentCell", slots: [])
    }
    static func n363(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.363", true) ? n364(c) : n365(c)
    }
    static func n364(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n365(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n366(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.366", true) ? n367(c) : AnyView(EmptyView())
    }
    static func n367(_ c: Projection) -> AnyView {
        c.render("InboxLoadMoreRow", slots: [])
    }
    static func n368(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.368", true) ? n369(c) : AnyView(EmptyView())
    }
    static func n369(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.369", true) ? n370(c) : n379(c)
    }
    static func n370(_ c: Projection) -> AnyView {
        c.first("AgentsSidebarView.370", false) ? n371(c) : n373(c)
    }
    static func n371(_ c: Projection) -> AnyView {
        n372(c)
    }
    static func n372(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n373(_ c: Projection) -> AnyView {
        n374(c)
    }
    static func n374(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n375(c)
            n376(c)
        })
    }
    static func n375(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n376(_ c: Projection) -> AnyView {
        n377(c)
    }
    static func n377(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n378(c) }.disabled(true))
    }
    static func n378(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n379(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n380(_ c: Projection) -> AnyView {
        n381(c)
    }
    static func n381(_ c: Projection) -> AnyView {
        AnyView(n382(c).padding())
    }
    static func n382(_ c: Projection) -> AnyView {
        AnyView(n383(c).buttonStyle(.plain))
    }
    static func n383(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n384(c) }.disabled(true))
    }
    static func n384(_ c: Projection) -> AnyView {
        n385(c)
    }
    static func n385(_ c: Projection) -> AnyView {
        n386(c)
    }
    static func n386(_ c: Projection) -> AnyView {
        AnyView(n387(c).padding())
    }
    static func n387(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n388(c)
            n389(c)
            n393(c)
        })
    }
    static func n388(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n389(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n390(c))
    }
    static func n390(_ c: Projection) -> AnyView {
        AnyView(n391(c).fixedSize())
    }
    static func n391(_ c: Projection) -> AnyView {
        n392(c)
    }
    static func n392(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n393(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview364: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentsSidebarView")
    }
}
#endif
