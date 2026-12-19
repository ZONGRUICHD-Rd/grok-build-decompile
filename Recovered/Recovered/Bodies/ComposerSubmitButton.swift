// cursor_ios.ComposerSubmitButton / Body 0x4b7af24 / getter 0x100bdb878 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected284 {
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
        AnyView(HStack {
            n9(c)
            n95(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.11", true) ? n12(c) : n54(c)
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
        AnyView(Button(action: {}) { n17(c) }.disabled(true))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).overlay { n52(c) })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).overlay { n49(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n24(c)
            n46(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Group {
            n26(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.26", false) ? n27(c) : n34(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.27", true) ? n28(c) : n31(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.34", false) ? n35(c) : n38(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.38", true) ? n39(c) : n41(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.46", true) ? n47(c) : AnyView(EmptyView())
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n49(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.49", true) ? n50(c) : AnyView(EmptyView())
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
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
        AnyView(Button(action: {}) { n58(c) }.disabled(true))
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).overlay { n93(c) })
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(n61(c).overlay { n90(c) })
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).padding())
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n65(c)
            n87(c)
        })
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(Group {
            n67(c)
        })
    }
    static func n67(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.67", false) ? n68(c) : n75(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.68", true) ? n69(c) : n72(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n75(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.75", false) ? n76(c) : n79(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n79(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.79", true) ? n80(c) : n82(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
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
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n87(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.87", true) ? n88(c) : AnyView(EmptyView())
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.90", true) ? n91(c) : AnyView(EmptyView())
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n93(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.93", true) ? n94(c) : AnyView(EmptyView())
    }
    static func n94(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n95(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.95", true) ? n96(c) : n272(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.96", false) ? n97(c) : n183(c)
    }
    static func n97(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.97", true) ? n98(c) : n143(c)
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
        n103(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n106(c) }.disabled(true))
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(n108(c).overlay { n141(c) })
    }
    static func n108(_ c: Projection) -> AnyView {
        AnyView(n109(c).overlay { n138(c) })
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
        AnyView(HStack {
            n113(c)
            n135(c)
        })
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        AnyView(Group {
            n115(c)
        })
    }
    static func n115(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.115", false) ? n116(c) : n123(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.116", true) ? n117(c) : n120(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        n122(c)
    }
    static func n122(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n123(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.123", false) ? n124(c) : n127(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        n126(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n127(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.127", true) ? n128(c) : n130(c)
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
    }
    static func n129(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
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
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n135(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.135", true) ? n136(c) : AnyView(EmptyView())
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n138(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.138", true) ? n139(c) : AnyView(EmptyView())
    }
    static func n139(_ c: Projection) -> AnyView {
        n140(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n141(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.141", true) ? n142(c) : AnyView(EmptyView())
    }
    static func n142(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        n145(c)
    }
    static func n145(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n146(c) }.disabled(true))
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        AnyView(n148(c).overlay { n181(c) })
    }
    static func n148(_ c: Projection) -> AnyView {
        AnyView(n149(c).overlay { n178(c) })
    }
    static func n149(_ c: Projection) -> AnyView {
        n150(c)
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        AnyView(n152(c).padding())
    }
    static func n152(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n153(c)
            n175(c)
        })
    }
    static func n153(_ c: Projection) -> AnyView {
        n154(c)
    }
    static func n154(_ c: Projection) -> AnyView {
        AnyView(Group {
            n155(c)
        })
    }
    static func n155(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.155", false) ? n156(c) : n163(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.156", true) ? n157(c) : n160(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        n158(c)
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n160(_ c: Projection) -> AnyView {
        n161(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        n162(c)
    }
    static func n162(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n163(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.163", false) ? n164(c) : n167(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        n166(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n167(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.167", true) ? n168(c) : n170(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
    }
    static func n170(_ c: Projection) -> AnyView {
        n171(c)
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
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n175(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.175", true) ? n176(c) : AnyView(EmptyView())
    }
    static func n176(_ c: Projection) -> AnyView {
        n177(c)
    }
    static func n177(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n178(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.178", true) ? n179(c) : AnyView(EmptyView())
    }
    static func n179(_ c: Projection) -> AnyView {
        n180(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n181(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.181", true) ? n182(c) : AnyView(EmptyView())
    }
    static func n182(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n183(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.183", false) ? n184(c) : n188(c)
    }
    static func n184(_ c: Projection) -> AnyView {
        n185(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        n186(c)
    }
    static func n186(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n187(c) }.disabled(true))
    }
    static func n187(_ c: Projection) -> AnyView {
        c.render("ComposerVoiceCallGlyph", slots: [])
    }
    static func n188(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.188", true) ? n189(c) : n231(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        n190(c)
    }
    static func n190(_ c: Projection) -> AnyView {
        n191(c)
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n194(c) }.disabled(true))
    }
    static func n194(_ c: Projection) -> AnyView {
        n195(c)
    }
    static func n195(_ c: Projection) -> AnyView {
        AnyView(n196(c).overlay { n229(c) })
    }
    static func n196(_ c: Projection) -> AnyView {
        AnyView(n197(c).overlay { n226(c) })
    }
    static func n197(_ c: Projection) -> AnyView {
        n198(c)
    }
    static func n198(_ c: Projection) -> AnyView {
        n199(c)
    }
    static func n199(_ c: Projection) -> AnyView {
        AnyView(n200(c).padding())
    }
    static func n200(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n201(c)
            n223(c)
        })
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        AnyView(Group {
            n203(c)
        })
    }
    static func n203(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.203", false) ? n204(c) : n211(c)
    }
    static func n204(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.204", true) ? n205(c) : n208(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        n206(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        n207(c)
    }
    static func n207(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n208(_ c: Projection) -> AnyView {
        n209(c)
    }
    static func n209(_ c: Projection) -> AnyView {
        n210(c)
    }
    static func n210(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n211(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.211", false) ? n212(c) : n215(c)
    }
    static func n212(_ c: Projection) -> AnyView {
        n213(c)
    }
    static func n213(_ c: Projection) -> AnyView {
        n214(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n215(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.215", true) ? n216(c) : n218(c)
    }
    static func n216(_ c: Projection) -> AnyView {
        n217(c)
    }
    static func n217(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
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
        n222(c)
    }
    static func n222(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n223(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.223", true) ? n224(c) : AnyView(EmptyView())
    }
    static func n224(_ c: Projection) -> AnyView {
        n225(c)
    }
    static func n225(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n226(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.226", true) ? n227(c) : AnyView(EmptyView())
    }
    static func n227(_ c: Projection) -> AnyView {
        n228(c)
    }
    static func n228(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n229(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.229", true) ? n230(c) : AnyView(EmptyView())
    }
    static func n230(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n231(_ c: Projection) -> AnyView {
        n232(c)
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        n234(c)
    }
    static func n234(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n235(c) }.disabled(true))
    }
    static func n235(_ c: Projection) -> AnyView {
        n236(c)
    }
    static func n236(_ c: Projection) -> AnyView {
        AnyView(n237(c).overlay { n270(c) })
    }
    static func n237(_ c: Projection) -> AnyView {
        AnyView(n238(c).overlay { n267(c) })
    }
    static func n238(_ c: Projection) -> AnyView {
        n239(c)
    }
    static func n239(_ c: Projection) -> AnyView {
        n240(c)
    }
    static func n240(_ c: Projection) -> AnyView {
        AnyView(n241(c).padding())
    }
    static func n241(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n242(c)
            n264(c)
        })
    }
    static func n242(_ c: Projection) -> AnyView {
        n243(c)
    }
    static func n243(_ c: Projection) -> AnyView {
        AnyView(Group {
            n244(c)
        })
    }
    static func n244(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.244", false) ? n245(c) : n252(c)
    }
    static func n245(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.245", true) ? n246(c) : n249(c)
    }
    static func n246(_ c: Projection) -> AnyView {
        n247(c)
    }
    static func n247(_ c: Projection) -> AnyView {
        n248(c)
    }
    static func n248(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n249(_ c: Projection) -> AnyView {
        n250(c)
    }
    static func n250(_ c: Projection) -> AnyView {
        n251(c)
    }
    static func n251(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "arrow.up")) : c.placeholder("Image")
    }
    static func n252(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.252", false) ? n253(c) : n256(c)
    }
    static func n253(_ c: Projection) -> AnyView {
        n254(c)
    }
    static func n254(_ c: Projection) -> AnyView {
        n255(c)
    }
    static func n255(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "stop.fill")) : c.placeholder("Image")
    }
    static func n256(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.256", true) ? n257(c) : n259(c)
    }
    static func n257(_ c: Projection) -> AnyView {
        n258(c)
    }
    static func n258(_ c: Projection) -> AnyView {
        c.render("DictationStopGlyph", slots: [])
    }
    static func n259(_ c: Projection) -> AnyView {
        n260(c)
    }
    static func n260(_ c: Projection) -> AnyView {
        n261(c)
    }
    static func n261(_ c: Projection) -> AnyView {
        n262(c)
    }
    static func n262(_ c: Projection) -> AnyView {
        n263(c)
    }
    static func n263(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "mic.fill")) : c.placeholder("Image")
    }
    static func n264(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.264", true) ? n265(c) : AnyView(EmptyView())
    }
    static func n265(_ c: Projection) -> AnyView {
        n266(c)
    }
    static func n266(_ c: Projection) -> AnyView {
        c.render("DictationReadout", slots: [])
    }
    static func n267(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.267", true) ? n268(c) : AnyView(EmptyView())
    }
    static func n268(_ c: Projection) -> AnyView {
        n269(c)
    }
    static func n269(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n270(_ c: Projection) -> AnyView {
        c.first("ComposerSubmitButton.270", true) ? n271(c) : AnyView(EmptyView())
    }
    static func n271(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n272(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview284: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerSubmitButton")
    }
}
#endif
