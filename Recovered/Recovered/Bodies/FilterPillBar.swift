// CursorUI.FilterPillBar / Body 0x4c832fa / getter 0x101ade960 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected546 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.2", false) ? n3(c) : n134(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).background { n126(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n67(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.9", true) ? n10(c) : n39(c)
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
        AnyView(Button(action: {}) { n15(c) }.disabled(true))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).background { n34(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).fixedSize())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n24(c)
            n26(c)
            n29(c)
            n32(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n35(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.35", true) ? n36(c) : n38(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("Color")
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
        AnyView(Button(action: {}) { n43(c) }.disabled(true))
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).background { n62(c) })
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(n47(c).padding())
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).padding())
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).fixedSize())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n52(c)
            n54(c)
            n57(c)
            n60(c)
        })
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.57", true) ? n58(c) : AnyView(EmptyView())
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.60", true) ? n61(c) : AnyView(EmptyView())
    }
    static func n61(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n63(c)
        })
    }
    static func n63(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.63", true) ? n64(c) : n66(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n66(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n68(c) })
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.68", true) ? n69(c) : n98(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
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
        AnyView(Button(action: {}) { n74(c) }.disabled(true))
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(n75(c).background { n93(c) })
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
        AnyView(n80(c).fixedSize())
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n83(c)
            n85(c)
            n88(c)
            n91(c)
        })
    }
    static func n83(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.83", true) ? n84(c) : AnyView(EmptyView())
    }
    static func n84(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n88(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.88", true) ? n89(c) : AnyView(EmptyView())
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n91(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.91", true) ? n92(c) : AnyView(EmptyView())
    }
    static func n92(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n94(c)
        })
    }
    static func n94(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.94", true) ? n95(c) : n97(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n97(_ c: Projection) -> AnyView {
        c.placeholder("Color")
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
        AnyView(Button(action: {}) { n102(c) }.disabled(true))
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(n103(c).background { n121(c) })
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(n106(c).padding())
    }
    static func n106(_ c: Projection) -> AnyView {
        AnyView(n107(c).padding())
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(n108(c).fixedSize())
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n111(c)
            n113(c)
            n116(c)
            n119(c)
        })
    }
    static func n111(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.111", true) ? n112(c) : AnyView(EmptyView())
    }
    static func n112(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n116(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.116", true) ? n117(c) : AnyView(EmptyView())
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n119(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.119", true) ? n120(c) : AnyView(EmptyView())
    }
    static func n120(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n121(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n122(c)
        })
    }
    static func n122(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.122", true) ? n123(c) : n125(c)
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n125(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n126(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.126", true) ? n127(c) : AnyView(EmptyView())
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
        AnyView(n131(c).background { n132(c) })
    }
    static func n131(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n132(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.132", true) ? n133(c) : AnyView(EmptyView())
    }
    static func n133(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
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
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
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
        AnyView(n144(c).background { n263(c) })
    }
    static func n144(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n145(c)
            n204(c)
        })
    }
    static func n145(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.145", true) ? n146(c) : AnyView(EmptyView())
    }
    static func n146(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.146", true) ? n147(c) : n176(c)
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
        AnyView(Button(action: {}) { n152(c) }.disabled(true))
    }
    static func n152(_ c: Projection) -> AnyView {
        AnyView(n153(c).background { n171(c) })
    }
    static func n153(_ c: Projection) -> AnyView {
        n154(c)
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        AnyView(n156(c).padding())
    }
    static func n156(_ c: Projection) -> AnyView {
        AnyView(n157(c).padding())
    }
    static func n157(_ c: Projection) -> AnyView {
        AnyView(n158(c).fixedSize())
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n161(c)
            n163(c)
            n166(c)
            n169(c)
        })
    }
    static func n161(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.161", true) ? n162(c) : AnyView(EmptyView())
    }
    static func n162(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n163(_ c: Projection) -> AnyView {
        n164(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n166(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.166", true) ? n167(c) : AnyView(EmptyView())
    }
    static func n167(_ c: Projection) -> AnyView {
        n168(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n169(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.169", true) ? n170(c) : AnyView(EmptyView())
    }
    static func n170(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n171(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n172(c)
        })
    }
    static func n172(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.172", true) ? n173(c) : n175(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        n174(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n175(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n176(_ c: Projection) -> AnyView {
        n177(c)
    }
    static func n177(_ c: Projection) -> AnyView {
        n178(c)
    }
    static func n178(_ c: Projection) -> AnyView {
        n179(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n180(c) }.disabled(true))
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(n181(c).background { n199(c) })
    }
    static func n181(_ c: Projection) -> AnyView {
        n182(c)
    }
    static func n182(_ c: Projection) -> AnyView {
        n183(c)
    }
    static func n183(_ c: Projection) -> AnyView {
        AnyView(n184(c).padding())
    }
    static func n184(_ c: Projection) -> AnyView {
        AnyView(n185(c).padding())
    }
    static func n185(_ c: Projection) -> AnyView {
        AnyView(n186(c).fixedSize())
    }
    static func n186(_ c: Projection) -> AnyView {
        n187(c)
    }
    static func n187(_ c: Projection) -> AnyView {
        n188(c)
    }
    static func n188(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n189(c)
            n191(c)
            n194(c)
            n197(c)
        })
    }
    static func n189(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.189", true) ? n190(c) : AnyView(EmptyView())
    }
    static func n190(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n194(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.194", true) ? n195(c) : AnyView(EmptyView())
    }
    static func n195(_ c: Projection) -> AnyView {
        n196(c)
    }
    static func n196(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n197(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.197", true) ? n198(c) : AnyView(EmptyView())
    }
    static func n198(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n199(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n200(c)
        })
    }
    static func n200(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.200", true) ? n201(c) : n203(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n203(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n204(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n205(c) })
    }
    static func n205(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.205", true) ? n206(c) : n235(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        n207(c)
    }
    static func n207(_ c: Projection) -> AnyView {
        n208(c)
    }
    static func n208(_ c: Projection) -> AnyView {
        n209(c)
    }
    static func n209(_ c: Projection) -> AnyView {
        n210(c)
    }
    static func n210(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n211(c) }.disabled(true))
    }
    static func n211(_ c: Projection) -> AnyView {
        AnyView(n212(c).background { n230(c) })
    }
    static func n212(_ c: Projection) -> AnyView {
        n213(c)
    }
    static func n213(_ c: Projection) -> AnyView {
        n214(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        AnyView(n215(c).padding())
    }
    static func n215(_ c: Projection) -> AnyView {
        AnyView(n216(c).padding())
    }
    static func n216(_ c: Projection) -> AnyView {
        AnyView(n217(c).fixedSize())
    }
    static func n217(_ c: Projection) -> AnyView {
        n218(c)
    }
    static func n218(_ c: Projection) -> AnyView {
        n219(c)
    }
    static func n219(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n220(c)
            n222(c)
            n225(c)
            n228(c)
        })
    }
    static func n220(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.220", true) ? n221(c) : AnyView(EmptyView())
    }
    static func n221(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n222(_ c: Projection) -> AnyView {
        n223(c)
    }
    static func n223(_ c: Projection) -> AnyView {
        n224(c)
    }
    static func n224(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n225(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.225", true) ? n226(c) : AnyView(EmptyView())
    }
    static func n226(_ c: Projection) -> AnyView {
        n227(c)
    }
    static func n227(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n228(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.228", true) ? n229(c) : AnyView(EmptyView())
    }
    static func n229(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n230(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n231(c)
        })
    }
    static func n231(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.231", true) ? n232(c) : n234(c)
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n234(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n235(_ c: Projection) -> AnyView {
        n236(c)
    }
    static func n236(_ c: Projection) -> AnyView {
        n237(c)
    }
    static func n237(_ c: Projection) -> AnyView {
        n238(c)
    }
    static func n238(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n239(c) }.disabled(true))
    }
    static func n239(_ c: Projection) -> AnyView {
        AnyView(n240(c).background { n258(c) })
    }
    static func n240(_ c: Projection) -> AnyView {
        n241(c)
    }
    static func n241(_ c: Projection) -> AnyView {
        n242(c)
    }
    static func n242(_ c: Projection) -> AnyView {
        AnyView(n243(c).padding())
    }
    static func n243(_ c: Projection) -> AnyView {
        AnyView(n244(c).padding())
    }
    static func n244(_ c: Projection) -> AnyView {
        AnyView(n245(c).fixedSize())
    }
    static func n245(_ c: Projection) -> AnyView {
        n246(c)
    }
    static func n246(_ c: Projection) -> AnyView {
        n247(c)
    }
    static func n247(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n248(c)
            n250(c)
            n253(c)
            n256(c)
        })
    }
    static func n248(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.248", true) ? n249(c) : AnyView(EmptyView())
    }
    static func n249(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n250(_ c: Projection) -> AnyView {
        n251(c)
    }
    static func n251(_ c: Projection) -> AnyView {
        n252(c)
    }
    static func n252(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n253(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.253", true) ? n254(c) : AnyView(EmptyView())
    }
    static func n254(_ c: Projection) -> AnyView {
        n255(c)
    }
    static func n255(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n256(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.256", true) ? n257(c) : AnyView(EmptyView())
    }
    static func n257(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n258(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n259(c)
        })
    }
    static func n259(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.259", true) ? n260(c) : n262(c)
    }
    static func n260(_ c: Projection) -> AnyView {
        n261(c)
    }
    static func n261(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n262(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n263(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.263", true) ? n264(c) : AnyView(EmptyView())
    }
    static func n264(_ c: Projection) -> AnyView {
        n265(c)
    }
    static func n265(_ c: Projection) -> AnyView {
        n266(c)
    }
    static func n266(_ c: Projection) -> AnyView {
        n267(c)
    }
    static func n267(_ c: Projection) -> AnyView {
        AnyView(n268(c).background { n269(c) })
    }
    static func n268(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n269(_ c: Projection) -> AnyView {
        c.first("FilterPillBar.269", true) ? n270(c) : AnyView(EmptyView())
    }
    static func n270(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview546: PreviewProvider {
    static var previews: some View {
        Projection().start("FilterPillBar")
    }
}
#endif
