// CursorUI.CursorButton / Body 0x4c7f914 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected523 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("CursorButton.0", true) ? n1(c) : n118(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("CursorButton.2", true) ? n3(c) : n61(c)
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
        AnyView(Button(action: { c.iconState?.confirm() }) { n8(c) }.disabled(c.iconState == nil))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).overlay { n59(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n56(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).background { n54(c) })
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
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n20(c)
            n25(c)
            n48(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("CursorButton.20", false) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("CursorButton.21", false) ? n22(c) : n24(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("CursorButton.25", true) ? n26(c) : n40(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("CursorButton.26", false) ? n27(c) : n30(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).fixedSize())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("CursorButton.32", false) ? n33(c) : n36(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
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
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("CursorButton.40", false) ? n41(c) : n44(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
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
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("CursorButton.48", false) ? n49(c) : AnyView(EmptyView())
    }
    static func n49(_ c: Projection) -> AnyView {
        c.first("CursorButton.49", false) ? n50(c) : n52(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.first("CursorButton.54", true) ? n55(c) : AnyView(EmptyView())
    }
    static func n55(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.iconState?.confirm() }) { n65(c) }.disabled(c.iconState == nil))
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).overlay { n116(c) })
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(n68(c).overlay { n113(c) })
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(n69(c).background { n111(c) })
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
        AnyView(n74(c).padding())
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(n75(c).padding())
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n77(c)
            n82(c)
            n105(c)
        })
    }
    static func n77(_ c: Projection) -> AnyView {
        c.first("CursorButton.77", false) ? n78(c) : AnyView(EmptyView())
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("CursorButton.78", false) ? n79(c) : n81(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n82(_ c: Projection) -> AnyView {
        c.first("CursorButton.82", true) ? n83(c) : n97(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        c.first("CursorButton.83", false) ? n84(c) : n87(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n87(_ c: Projection) -> AnyView {
        AnyView(n88(c).fixedSize())
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.first("CursorButton.89", false) ? n90(c) : n93(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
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
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n97(_ c: Projection) -> AnyView {
        c.first("CursorButton.97", false) ? n98(c) : n101(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        n99(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        n103(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n105(_ c: Projection) -> AnyView {
        c.first("CursorButton.105", false) ? n106(c) : AnyView(EmptyView())
    }
    static func n106(_ c: Projection) -> AnyView {
        c.first("CursorButton.106", false) ? n107(c) : n109(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n111(_ c: Projection) -> AnyView {
        c.first("CursorButton.111", true) ? n112(c) : AnyView(EmptyView())
    }
    static func n112(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n118(_ c: Projection) -> AnyView {
        c.first("CursorButton.118", true) ? n119(c) : n177(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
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
        AnyView(Button(action: { c.iconState?.confirm() }) { n124(c) }.disabled(c.iconState == nil))
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        AnyView(n126(c).overlay { n175(c) })
    }
    static func n126(_ c: Projection) -> AnyView {
        AnyView(n127(c).overlay { n172(c) })
    }
    static func n127(_ c: Projection) -> AnyView {
        AnyView(n128(c).background { n170(c) })
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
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
        AnyView(n133(c).padding())
    }
    static func n133(_ c: Projection) -> AnyView {
        AnyView(n134(c).padding())
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n136(c)
            n141(c)
            n164(c)
        })
    }
    static func n136(_ c: Projection) -> AnyView {
        c.first("CursorButton.136", false) ? n137(c) : AnyView(EmptyView())
    }
    static func n137(_ c: Projection) -> AnyView {
        c.first("CursorButton.137", false) ? n138(c) : n140(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n140(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n141(_ c: Projection) -> AnyView {
        c.first("CursorButton.141", true) ? n142(c) : n156(c)
    }
    static func n142(_ c: Projection) -> AnyView {
        c.first("CursorButton.142", false) ? n143(c) : n146(c)
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        n145(c)
    }
    static func n145(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n146(_ c: Projection) -> AnyView {
        AnyView(n147(c).fixedSize())
    }
    static func n147(_ c: Projection) -> AnyView {
        n148(c)
    }
    static func n148(_ c: Projection) -> AnyView {
        c.first("CursorButton.148", false) ? n149(c) : n152(c)
    }
    static func n149(_ c: Projection) -> AnyView {
        n150(c)
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n152(_ c: Projection) -> AnyView {
        n153(c)
    }
    static func n153(_ c: Projection) -> AnyView {
        n154(c)
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n156(_ c: Projection) -> AnyView {
        c.first("CursorButton.156", false) ? n157(c) : n160(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        n158(c)
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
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
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n164(_ c: Projection) -> AnyView {
        c.first("CursorButton.164", false) ? n165(c) : AnyView(EmptyView())
    }
    static func n165(_ c: Projection) -> AnyView {
        c.first("CursorButton.165", false) ? n166(c) : n168(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        n167(c)
    }
    static func n167(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n170(_ c: Projection) -> AnyView {
        c.first("CursorButton.170", true) ? n171(c) : AnyView(EmptyView())
    }
    static func n171(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n172(_ c: Projection) -> AnyView {
        n173(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        n174(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n175(_ c: Projection) -> AnyView {
        n176(c)
    }
    static func n176(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n177(_ c: Projection) -> AnyView {
        n178(c)
    }
    static func n178(_ c: Projection) -> AnyView {
        n179(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        n180(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.iconState?.confirm() }) { n181(c) }.disabled(c.iconState == nil))
    }
    static func n181(_ c: Projection) -> AnyView {
        n182(c)
    }
    static func n182(_ c: Projection) -> AnyView {
        AnyView(n183(c).overlay { n232(c) })
    }
    static func n183(_ c: Projection) -> AnyView {
        AnyView(n184(c).overlay { n229(c) })
    }
    static func n184(_ c: Projection) -> AnyView {
        AnyView(n185(c).background { n227(c) })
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
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        AnyView(n190(c).padding())
    }
    static func n190(_ c: Projection) -> AnyView {
        AnyView(n191(c).padding())
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n193(c)
            n198(c)
            n221(c)
        })
    }
    static func n193(_ c: Projection) -> AnyView {
        c.first("CursorButton.193", false) ? n194(c) : AnyView(EmptyView())
    }
    static func n194(_ c: Projection) -> AnyView {
        c.first("CursorButton.194", false) ? n195(c) : n197(c)
    }
    static func n195(_ c: Projection) -> AnyView {
        n196(c)
    }
    static func n196(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n197(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n198(_ c: Projection) -> AnyView {
        c.first("CursorButton.198", true) ? n199(c) : n213(c)
    }
    static func n199(_ c: Projection) -> AnyView {
        c.first("CursorButton.199", false) ? n200(c) : n203(c)
    }
    static func n200(_ c: Projection) -> AnyView {
        n201(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n203(_ c: Projection) -> AnyView {
        AnyView(n204(c).fixedSize())
    }
    static func n204(_ c: Projection) -> AnyView {
        n205(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        c.first("CursorButton.205", false) ? n206(c) : n209(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        n207(c)
    }
    static func n207(_ c: Projection) -> AnyView {
        n208(c)
    }
    static func n208(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n209(_ c: Projection) -> AnyView {
        n210(c)
    }
    static func n210(_ c: Projection) -> AnyView {
        n211(c)
    }
    static func n211(_ c: Projection) -> AnyView {
        n212(c)
    }
    static func n212(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n213(_ c: Projection) -> AnyView {
        c.first("CursorButton.213", false) ? n214(c) : n217(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        n215(c)
    }
    static func n215(_ c: Projection) -> AnyView {
        n216(c)
    }
    static func n216(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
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
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n221(_ c: Projection) -> AnyView {
        c.first("CursorButton.221", false) ? n222(c) : AnyView(EmptyView())
    }
    static func n222(_ c: Projection) -> AnyView {
        c.first("CursorButton.222", false) ? n223(c) : n225(c)
    }
    static func n223(_ c: Projection) -> AnyView {
        n224(c)
    }
    static func n224(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n225(_ c: Projection) -> AnyView {
        n226(c)
    }
    static func n226(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n227(_ c: Projection) -> AnyView {
        c.first("CursorButton.227", true) ? n228(c) : AnyView(EmptyView())
    }
    static func n228(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n229(_ c: Projection) -> AnyView {
        n230(c)
    }
    static func n230(_ c: Projection) -> AnyView {
        n231(c)
    }
    static func n231(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview523: PreviewProvider {
    static var previews: some View {
        Projection().start("CursorButton")
    }
}
#endif
