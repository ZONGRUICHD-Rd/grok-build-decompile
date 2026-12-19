// cursor_ios.InboxOverviewPane / Body 0x4be4a5e / getter 0x100ea7d8c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected369 {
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
        c.first("InboxOverviewPane.6", false) ? n7(c) : n122(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("FloatingComposerModifier", base: n8(c))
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
        c.render("RemoteControlRevokeAlerts", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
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
        c.render("ProjectInvitePresentation", base: n17(c))
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("AcceptComposerImageDropsModifier", base: n18(c))
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n19(c))
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n21(c)
        })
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
        c.render("InboxRemoteControlRefresh", base: n26(c))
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
        AnyView(n33(c).listStyle(.plain))
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(List {
            n34(c)
            n36(c)
            n41(c)
            n42(c)
            n51(c)
            n60(c)
            n96(c)
            n105(c)
            n120(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("ViewTitle", slots: [n35(c)])
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("InboxStatusTileGrid", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("InboxProjectsSection", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.42", true) ? n43(c) : AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).padding())
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).padding())
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n50(c)])
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n52(c) })
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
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
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).buttonStyle(.plain))
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n59(c) }.disabled(true))
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(Group {
            n61(c)
            n90(c)
        })
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n62(c) })
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(Group {
            n63(c)
            n81(c)
        })
    }
    static func n63(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.63", true) ? n64(c) : n73(c)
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
        AnyView(n70(c).padding())
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(n71(c).padding())
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n72(c)])
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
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
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        AnyView(n78(c).padding())
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(n79(c).padding())
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n80(c)])
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n81(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n82(c) })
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
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        AnyView(n88(c).buttonStyle(.plain))
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n89(c) }.disabled(true))
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.90", true) ? n91(c) : AnyView(EmptyView())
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
        c.render("InlineLoadingRow", slots: [])
    }
    static func n96(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.96", true) ? n97(c) : AnyView(EmptyView())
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
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(n103(c).buttonStyle(.plain))
    }
    static func n103(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n104(c) }.disabled(true))
    }
    static func n104(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n105(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.105", true) ? n106(c) : AnyView(EmptyView())
    }
    static func n106(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.106", true) ? n107(c) : n119(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.107", false) ? n108(c) : n113(c)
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
        n112(c)
    }
    static func n112(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        AnyView(n117(c).padding())
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n119(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n120(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.120", true) ? n121(c) : AnyView(EmptyView())
    }
    static func n121(_ c: Projection) -> AnyView {
        c.render("InboxRemoteControlRows", slots: [])
    }
    static func n122(_ c: Projection) -> AnyView {
        AnyView(n123(c).background { n241(c) })
    }
    static func n123(_ c: Projection) -> AnyView {
        c.render("FloatingComposerModifier", base: n124(c))
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        n126(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n127(c)
        })
    }
    static func n127(_ c: Projection) -> AnyView {
        n128(c)
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
    }
    static func n129(_ c: Projection) -> AnyView {
        n130(c)
    }
    static func n130(_ c: Projection) -> AnyView {
        c.render("RemoteControlRevokeAlerts", base: n131(c))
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
        c.render("ProjectInvitePresentation", base: n136(c))
    }
    static func n136(_ c: Projection) -> AnyView {
        c.render("AcceptComposerImageDropsModifier", base: n137(c))
    }
    static func n137(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n138(c))
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n140(c)
        })
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        n142(c)
    }
    static func n142(_ c: Projection) -> AnyView {
        n143(c)
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        c.render("InboxRemoteControlRefresh", base: n145(c))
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
        n149(c)
    }
    static func n149(_ c: Projection) -> AnyView {
        n150(c)
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        AnyView(n152(c).listStyle(.plain))
    }
    static func n152(_ c: Projection) -> AnyView {
        AnyView(List {
            n153(c)
            n155(c)
            n160(c)
            n161(c)
            n170(c)
            n179(c)
            n215(c)
            n224(c)
            n239(c)
        })
    }
    static func n153(_ c: Projection) -> AnyView {
        c.render("ViewTitle", slots: [n154(c)])
    }
    static func n154(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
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
        AnyView(n159(c).padding())
    }
    static func n159(_ c: Projection) -> AnyView {
        c.render("InboxStatusTileGrid", slots: [])
    }
    static func n160(_ c: Projection) -> AnyView {
        c.render("InboxProjectsSection", slots: [])
    }
    static func n161(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.161", true) ? n162(c) : AnyView(EmptyView())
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
        n166(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        AnyView(n167(c).padding())
    }
    static func n167(_ c: Projection) -> AnyView {
        AnyView(n168(c).padding())
    }
    static func n168(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n169(c)])
    }
    static func n169(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n170(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n171(c) })
    }
    static func n171(_ c: Projection) -> AnyView {
        n172(c)
    }
    static func n172(_ c: Projection) -> AnyView {
        n173(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        n174(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        n175(c)
    }
    static func n175(_ c: Projection) -> AnyView {
        n176(c)
    }
    static func n176(_ c: Projection) -> AnyView {
        AnyView(n177(c).buttonStyle(.plain))
    }
    static func n177(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n178(c) }.disabled(true))
    }
    static func n178(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n179(_ c: Projection) -> AnyView {
        AnyView(Group {
            n180(c)
            n209(c)
        })
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n181(c) })
    }
    static func n181(_ c: Projection) -> AnyView {
        AnyView(Group {
            n182(c)
            n200(c)
        })
    }
    static func n182(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.182", true) ? n183(c) : n192(c)
    }
    static func n183(_ c: Projection) -> AnyView {
        n184(c)
    }
    static func n184(_ c: Projection) -> AnyView {
        n185(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        n186(c)
    }
    static func n186(_ c: Projection) -> AnyView {
        n187(c)
    }
    static func n187(_ c: Projection) -> AnyView {
        n188(c)
    }
    static func n188(_ c: Projection) -> AnyView {
        AnyView(n189(c).padding())
    }
    static func n189(_ c: Projection) -> AnyView {
        AnyView(n190(c).padding())
    }
    static func n190(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n191(c)])
    }
    static func n191(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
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
        AnyView(n197(c).padding())
    }
    static func n197(_ c: Projection) -> AnyView {
        AnyView(n198(c).padding())
    }
    static func n198(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n199(c)])
    }
    static func n199(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n200(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n201(c) })
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        n203(c)
    }
    static func n203(_ c: Projection) -> AnyView {
        n204(c)
    }
    static func n204(_ c: Projection) -> AnyView {
        n205(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        n206(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        AnyView(n207(c).buttonStyle(.plain))
    }
    static func n207(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n208(c) }.disabled(true))
    }
    static func n208(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n209(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.209", true) ? n210(c) : AnyView(EmptyView())
    }
    static func n210(_ c: Projection) -> AnyView {
        n211(c)
    }
    static func n211(_ c: Projection) -> AnyView {
        n212(c)
    }
    static func n212(_ c: Projection) -> AnyView {
        n213(c)
    }
    static func n213(_ c: Projection) -> AnyView {
        n214(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n215(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.215", true) ? n216(c) : AnyView(EmptyView())
    }
    static func n216(_ c: Projection) -> AnyView {
        n217(c)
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
        n221(c)
    }
    static func n221(_ c: Projection) -> AnyView {
        AnyView(n222(c).buttonStyle(.plain))
    }
    static func n222(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n223(c) }.disabled(true))
    }
    static func n223(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n224(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.224", true) ? n225(c) : AnyView(EmptyView())
    }
    static func n225(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.225", true) ? n226(c) : n238(c)
    }
    static func n226(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.226", false) ? n227(c) : n232(c)
    }
    static func n227(_ c: Projection) -> AnyView {
        n228(c)
    }
    static func n228(_ c: Projection) -> AnyView {
        n229(c)
    }
    static func n229(_ c: Projection) -> AnyView {
        n230(c)
    }
    static func n230(_ c: Projection) -> AnyView {
        n231(c)
    }
    static func n231(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        n234(c)
    }
    static func n234(_ c: Projection) -> AnyView {
        n235(c)
    }
    static func n235(_ c: Projection) -> AnyView {
        AnyView(n236(c).padding())
    }
    static func n236(_ c: Projection) -> AnyView {
        n237(c)
    }
    static func n237(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n238(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n239(_ c: Projection) -> AnyView {
        c.first("InboxOverviewPane.239", true) ? n240(c) : AnyView(EmptyView())
    }
    static func n240(_ c: Projection) -> AnyView {
        c.render("InboxRemoteControlRows", slots: [])
    }
    static func n241(_ c: Projection) -> AnyView {
        c.render("NavigationPopProgressObserver", slots: [])
    }
}

#if DEBUG
struct BodyPreview369: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxOverviewPane")
    }
}
#endif
