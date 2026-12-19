// cursor_ios.RuntimeSheet / Body 0x4b964d0 / getter 0x100cbe568 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected309 {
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
        c.first("RuntimeSheet.6", false) ? n7(c) : n8(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        AnyView(NavigationStack {
            n13(c)
        })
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
        AnyView(LocalBinding("") { query in n17(c).searchable(text: query, prompt: Text(verbatim: "Runtimes...")) })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "workerPicker.close") } })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).navigationTitle("Runtime"))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ScrollViewReader { _ in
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
        c.render("MenuSections", slots: [n24(c)])
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(Group {
            n25(c)
            n44(c)
            n61(c)
            n85(c)
            n142(c)
            n178(c)
            n187(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n27(c), n28(c)])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Group {
            n31(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.31", true) ? n32(c) : n39(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.32", true) ? n33(c) : n36(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n35(c) }.disabled(true))
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("RemoteControlComputerCell", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n38(c) }.disabled(true))
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.39", true) ? n40(c) : n43(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n42(c) }.disabled(true))
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(Group {
            n45(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.46", true) ? n47(c) : n54(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n48(c), n49(c)])
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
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
        AnyView(Button(action: {}) { n53(c) }.disabled(true))
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n55(c), n56(c)])
    }
    static func n55(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n60(c) }.disabled(true))
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(Group {
            n62(c)
        })
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.62", true) ? n63(c) : AnyView(EmptyView())
    }
    static func n63(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.63", true) ? n64(c) : n76(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n65(c), n66(c)])
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("RemoteControlTarget")
    }
    static func n66(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.66", true) ? n67(c) : n72(c)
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
        AnyView(Button(action: {}) { n71(c) }.disabled(true))
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("RemoteControlComputerCell", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n75(c) }.disabled(true))
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("RemoteControlComputerCell", slots: [])
    }
    static func n76(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n77(c), n78(c)])
    }
    static func n77(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(n80(c).padding())
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(n81(c).padding())
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n83(c)
            n84(c)
        })
    }
    static func n83(_ c: Projection) -> AnyView {
        c.candidate("Target Unavailable", "Text")
    }
    static func n84(_ c: Projection) -> AnyView {
        c.candidate("Couldn't Refresh Machines", "Text")
    }
    static func n85(_ c: Projection) -> AnyView {
        AnyView(Group {
            n86(c)
        })
    }
    static func n86(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.86", true) ? n87(c) : AnyView(EmptyView())
    }
    static func n87(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.87", true) ? n88(c) : n111(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.88", true) ? n89(c) : n108(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.89", true) ? n90(c) : n99(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n91(c), n92(c)])
    }
    static func n91(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(n94(c).padding())
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(n95(c).padding())
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n97(c)
            n98(c)
        })
    }
    static func n97(_ c: Projection) -> AnyView {
        c.candidate("Runtime", "Text")
    }
    static func n98(_ c: Projection) -> AnyView {
        c.candidate("Active", "Text")
    }
    static func n99(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n100(c), n101(c)])
    }
    static func n100(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(n103(c).padding())
    }
    static func n103(_ c: Projection) -> AnyView {
        AnyView(n104(c).padding())
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n106(c)
            n107(c)
        })
    }
    static func n106(_ c: Projection) -> AnyView {
        c.candidate("OK", "Text")
    }
    static func n107(_ c: Projection) -> AnyView {
        c.candidate("Choose another repository or environment, then try changing the runtime again.", "Text")
    }
    static func n108(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.108", false) ? n109(c) : n110(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n110(_ c: Projection) -> AnyView {
        c.render("RuntimeStateSection", slots: [])
    }
    static func n111(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.111", true) ? n112(c) : n123(c)
    }
    static func n112(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.112", true) ? n113(c) : n114(c)
    }
    static func n113(_ c: Projection) -> AnyView {
        c.render("RuntimeStateSection", slots: [])
    }
    static func n114(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n115(c), n116(c)])
    }
    static func n115(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        AnyView(n118(c).padding())
    }
    static func n118(_ c: Projection) -> AnyView {
        AnyView(n119(c).padding())
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n121(c)
            n122(c)
        })
    }
    static func n121(_ c: Projection) -> AnyView {
        c.candidate("Grok Build", "Text")
    }
    static func n122(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n123(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.123", false) ? n124(c) : n125(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n125(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n126(c), n127(c)])
    }
    static func n126(_ c: Projection) -> AnyView {
        c.placeholder("RemoteControlMachine")
    }
    static func n127(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.127", true) ? n128(c) : n138(c)
    }
    static func n128(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.128", true) ? n129(c) : n134(c)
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
        AnyView(Button(action: {}) { n133(c) }.disabled(true))
    }
    static func n133(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n137(c) }.disabled(true))
    }
    static func n137(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        n140(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n141(c) }.disabled(true))
    }
    static func n141(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n142(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.142", true) ? n143(c) : AnyView(EmptyView())
    }
    static func n143(_ c: Projection) -> AnyView {
        AnyView(Group {
            n144(c)
        })
    }
    static func n144(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.144", true) ? n145(c) : AnyView(EmptyView())
    }
    static func n145(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.145", true) ? n146(c) : n160(c)
    }
    static func n146(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.146", false) ? n147(c) : n157(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.147", true) ? n148(c) : n156(c)
    }
    static func n148(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n149(c) })
    }
    static func n149(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n150(c), n151(c)])
    }
    static func n150(_ c: Projection) -> AnyView {
        c.placeholder("PoolInfo")
    }
    static func n151(_ c: Projection) -> AnyView {
        n152(c)
    }
    static func n152(_ c: Projection) -> AnyView {
        n153(c)
    }
    static func n153(_ c: Projection) -> AnyView {
        n154(c)
    }
    static func n154(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n155(c) }.disabled(true))
    }
    static func n155(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n156(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n157(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.157", true) ? n158(c) : n159(c)
    }
    static func n158(_ c: Projection) -> AnyView {
        c.render("RuntimeStateSection", slots: [])
    }
    static func n159(_ c: Projection) -> AnyView {
        c.render("RuntimeStateSection", slots: [])
    }
    static func n160(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.160", true) ? n161(c) : n169(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n162(c) })
    }
    static func n162(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n163(c), n164(c)])
    }
    static func n163(_ c: Projection) -> AnyView {
        c.placeholder("PoolInfo")
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        n166(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        n167(c)
    }
    static func n167(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n168(c) }.disabled(true))
    }
    static func n168(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n169(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n170(c), n171(c)])
    }
    static func n170(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n171(_ c: Projection) -> AnyView {
        n172(c)
    }
    static func n172(_ c: Projection) -> AnyView {
        AnyView(n173(c).padding())
    }
    static func n173(_ c: Projection) -> AnyView {
        AnyView(n174(c).padding())
    }
    static func n174(_ c: Projection) -> AnyView {
        n175(c)
    }
    static func n175(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n176(c)
            n177(c)
        })
    }
    static func n176(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n177(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n178(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.178", true) ? n179(c) : AnyView(EmptyView())
    }
    static func n179(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.179", true) ? n180(c) : n184(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        n181(c)
    }
    static func n181(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n182(c), n183(c)])
    }
    static func n182(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n183(_ c: Projection) -> AnyView {
        c.render("RemoteControlEnableContent", slots: [])
    }
    static func n184(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n185(c), n186(c)])
    }
    static func n185(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n186(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n187(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.187", true) ? n188(c) : AnyView(EmptyView())
    }
    static func n188(_ c: Projection) -> AnyView {
        c.first("RuntimeSheet.188", true) ? n189(c) : n192(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        AnyView(n190(c).padding())
    }
    static func n190(_ c: Projection) -> AnyView {
        n191(c)
    }
    static func n191(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        AnyView(n194(c).padding())
    }
    static func n194(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview309: PreviewProvider {
    static var previews: some View {
        Projection().start("RuntimeSheet")
    }
}
#endif
