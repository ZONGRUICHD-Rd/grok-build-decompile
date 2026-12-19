// cursor_ios.AgentCell / Body 0x4af7014 / getter 0x10081aefc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected48 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n2(c))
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
        AnyView(n6(c).overlay { n696(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Group {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("AgentCell.7", true) ? n8(c) : n352(c)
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
        AnyView(Group {
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("AgentCell.12", true) ? n13(c) : n256(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("AgentCell.13", true) ? n14(c) : n136(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("AgentCell.14", true) ? n15(c) : n76(c)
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
        AnyView(NavigationLink(destination: EmptyView()) { n19(c) }.disabled(true))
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
        AnyView(n23(c).overlay { n70(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n25(c)
            n68(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n29(c)
            n32(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n65(c)
        })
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
            n42(c)
            n46(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n37(c))
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).fixedSize())
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("AgentCell.42", true) ? n43(c) : AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("AgentCell.46", true) ? n47(c) : AnyView(EmptyView())
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(Group {
            n48(c)
            n49(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n51(c)
            n54(c)
            n57(c)
        })
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("AgentCell.51", true) ? n52(c) : AnyView(EmptyView())
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.first("AgentCell.54", true) ? n55(c) : AnyView(EmptyView())
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(n56(c).padding())
    }
    static func n56(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("AgentCell.57", true) ? n58(c) : n63(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("AgentCell.58", true) ? n59(c) : n61(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).padding())
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).padding())
    }
    static func n62(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n65(_ c: Projection) -> AnyView {
        c.first("AgentCell.65", true) ? n66(c) : AnyView(EmptyView())
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("AgentCell.68", true) ? n69(c) : AnyView(EmptyView())
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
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
        c.placeholder("_ShapeView")
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(NavigationLink(destination: EmptyView()) { n79(c) }.disabled(true))
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(n83(c).overlay { n130(c) })
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(n84(c).padding())
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n85(c)
            n128(c)
        })
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(n87(c).padding())
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n89(c)
            n92(c)
        })
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n92(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n93(c)
            n125(c)
        })
    }
    static func n93(_ c: Projection) -> AnyView {
        n94(c)
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n96(c)
            n102(c)
            n106(c)
        })
    }
    static func n96(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n97(c))
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        n99(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        AnyView(n100(c).fixedSize())
    }
    static func n100(_ c: Projection) -> AnyView {
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n102(_ c: Projection) -> AnyView {
        c.first("AgentCell.102", true) ? n103(c) : AnyView(EmptyView())
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        AnyView(n105(c).padding())
    }
    static func n105(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n106(_ c: Projection) -> AnyView {
        c.first("AgentCell.106", true) ? n107(c) : AnyView(EmptyView())
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(Group {
            n108(c)
            n109(c)
        })
    }
    static func n108(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n111(c)
            n114(c)
            n117(c)
        })
    }
    static func n111(_ c: Projection) -> AnyView {
        c.first("AgentCell.111", true) ? n112(c) : AnyView(EmptyView())
    }
    static func n112(_ c: Projection) -> AnyView {
        n113(c)
    }
    static func n113(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n114(_ c: Projection) -> AnyView {
        c.first("AgentCell.114", true) ? n115(c) : AnyView(EmptyView())
    }
    static func n115(_ c: Projection) -> AnyView {
        AnyView(n116(c).padding())
    }
    static func n116(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n117(_ c: Projection) -> AnyView {
        c.first("AgentCell.117", true) ? n118(c) : n123(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        c.first("AgentCell.118", true) ? n119(c) : n121(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        AnyView(n120(c).padding())
    }
    static func n120(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n121(_ c: Projection) -> AnyView {
        AnyView(n122(c).padding())
    }
    static func n122(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n125(_ c: Projection) -> AnyView {
        c.first("AgentCell.125", true) ? n126(c) : AnyView(EmptyView())
    }
    static func n126(_ c: Projection) -> AnyView {
        n127(c)
    }
    static func n127(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n128(_ c: Projection) -> AnyView {
        c.first("AgentCell.128", true) ? n129(c) : AnyView(EmptyView())
    }
    static func n129(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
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
        AnyView(n134(c).padding())
    }
    static func n134(_ c: Projection) -> AnyView {
        AnyView(n135(c).padding())
    }
    static func n135(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n136(_ c: Projection) -> AnyView {
        c.first("AgentCell.136", true) ? n137(c) : n197(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n140(c) }.disabled(true))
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
        AnyView(n144(c).overlay { n191(c) })
    }
    static func n144(_ c: Projection) -> AnyView {
        AnyView(n145(c).padding())
    }
    static func n145(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n146(c)
            n189(c)
        })
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        AnyView(n148(c).padding())
    }
    static func n148(_ c: Projection) -> AnyView {
        n149(c)
    }
    static func n149(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n150(c)
            n153(c)
        })
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        n152(c)
    }
    static func n152(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n153(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n154(c)
            n186(c)
        })
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        n156(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n157(c)
            n163(c)
            n167(c)
        })
    }
    static func n157(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n158(c))
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        AnyView(n161(c).fixedSize())
    }
    static func n161(_ c: Projection) -> AnyView {
        n162(c)
    }
    static func n162(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n163(_ c: Projection) -> AnyView {
        c.first("AgentCell.163", true) ? n164(c) : AnyView(EmptyView())
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        AnyView(n166(c).padding())
    }
    static func n166(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n167(_ c: Projection) -> AnyView {
        c.first("AgentCell.167", true) ? n168(c) : AnyView(EmptyView())
    }
    static func n168(_ c: Projection) -> AnyView {
        AnyView(Group {
            n169(c)
            n170(c)
        })
    }
    static func n169(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n170(_ c: Projection) -> AnyView {
        n171(c)
    }
    static func n171(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n172(c)
            n175(c)
            n178(c)
        })
    }
    static func n172(_ c: Projection) -> AnyView {
        c.first("AgentCell.172", true) ? n173(c) : AnyView(EmptyView())
    }
    static func n173(_ c: Projection) -> AnyView {
        n174(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n175(_ c: Projection) -> AnyView {
        c.first("AgentCell.175", true) ? n176(c) : AnyView(EmptyView())
    }
    static func n176(_ c: Projection) -> AnyView {
        AnyView(n177(c).padding())
    }
    static func n177(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n178(_ c: Projection) -> AnyView {
        c.first("AgentCell.178", true) ? n179(c) : n184(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        c.first("AgentCell.179", true) ? n180(c) : n182(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(n181(c).padding())
    }
    static func n181(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n182(_ c: Projection) -> AnyView {
        AnyView(n183(c).padding())
    }
    static func n183(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n184(_ c: Projection) -> AnyView {
        n185(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n186(_ c: Projection) -> AnyView {
        c.first("AgentCell.186", true) ? n187(c) : AnyView(EmptyView())
    }
    static func n187(_ c: Projection) -> AnyView {
        n188(c)
    }
    static func n188(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n189(_ c: Projection) -> AnyView {
        c.first("AgentCell.189", true) ? n190(c) : AnyView(EmptyView())
    }
    static func n190(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        n194(c)
    }
    static func n194(_ c: Projection) -> AnyView {
        AnyView(n195(c).padding())
    }
    static func n195(_ c: Projection) -> AnyView {
        AnyView(n196(c).padding())
    }
    static func n196(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n197(_ c: Projection) -> AnyView {
        n198(c)
    }
    static func n198(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n199(c) }.disabled(true))
    }
    static func n199(_ c: Projection) -> AnyView {
        n200(c)
    }
    static func n200(_ c: Projection) -> AnyView {
        n201(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        AnyView(n203(c).overlay { n250(c) })
    }
    static func n203(_ c: Projection) -> AnyView {
        AnyView(n204(c).padding())
    }
    static func n204(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n205(c)
            n248(c)
        })
    }
    static func n205(_ c: Projection) -> AnyView {
        n206(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        AnyView(n207(c).padding())
    }
    static func n207(_ c: Projection) -> AnyView {
        n208(c)
    }
    static func n208(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n209(c)
            n212(c)
        })
    }
    static func n209(_ c: Projection) -> AnyView {
        n210(c)
    }
    static func n210(_ c: Projection) -> AnyView {
        n211(c)
    }
    static func n211(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n212(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n213(c)
            n245(c)
        })
    }
    static func n213(_ c: Projection) -> AnyView {
        n214(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        n215(c)
    }
    static func n215(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n216(c)
            n222(c)
            n226(c)
        })
    }
    static func n216(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n217(c))
    }
    static func n217(_ c: Projection) -> AnyView {
        n218(c)
    }
    static func n218(_ c: Projection) -> AnyView {
        n219(c)
    }
    static func n219(_ c: Projection) -> AnyView {
        AnyView(n220(c).fixedSize())
    }
    static func n220(_ c: Projection) -> AnyView {
        n221(c)
    }
    static func n221(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n222(_ c: Projection) -> AnyView {
        c.first("AgentCell.222", true) ? n223(c) : AnyView(EmptyView())
    }
    static func n223(_ c: Projection) -> AnyView {
        n224(c)
    }
    static func n224(_ c: Projection) -> AnyView {
        AnyView(n225(c).padding())
    }
    static func n225(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n226(_ c: Projection) -> AnyView {
        c.first("AgentCell.226", true) ? n227(c) : AnyView(EmptyView())
    }
    static func n227(_ c: Projection) -> AnyView {
        AnyView(Group {
            n228(c)
            n229(c)
        })
    }
    static func n228(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n229(_ c: Projection) -> AnyView {
        n230(c)
    }
    static func n230(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n231(c)
            n234(c)
            n237(c)
        })
    }
    static func n231(_ c: Projection) -> AnyView {
        c.first("AgentCell.231", true) ? n232(c) : AnyView(EmptyView())
    }
    static func n232(_ c: Projection) -> AnyView {
        n233(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n234(_ c: Projection) -> AnyView {
        c.first("AgentCell.234", true) ? n235(c) : AnyView(EmptyView())
    }
    static func n235(_ c: Projection) -> AnyView {
        AnyView(n236(c).padding())
    }
    static func n236(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n237(_ c: Projection) -> AnyView {
        c.first("AgentCell.237", true) ? n238(c) : n243(c)
    }
    static func n238(_ c: Projection) -> AnyView {
        c.first("AgentCell.238", true) ? n239(c) : n241(c)
    }
    static func n239(_ c: Projection) -> AnyView {
        AnyView(n240(c).padding())
    }
    static func n240(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n241(_ c: Projection) -> AnyView {
        AnyView(n242(c).padding())
    }
    static func n242(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n243(_ c: Projection) -> AnyView {
        n244(c)
    }
    static func n244(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n245(_ c: Projection) -> AnyView {
        c.first("AgentCell.245", true) ? n246(c) : AnyView(EmptyView())
    }
    static func n246(_ c: Projection) -> AnyView {
        n247(c)
    }
    static func n247(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n248(_ c: Projection) -> AnyView {
        c.first("AgentCell.248", true) ? n249(c) : AnyView(EmptyView())
    }
    static func n249(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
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
        AnyView(n254(c).padding())
    }
    static func n254(_ c: Projection) -> AnyView {
        AnyView(n255(c).padding())
    }
    static func n255(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n256(_ c: Projection) -> AnyView {
        c.first("AgentCell.256", true) ? n257(c) : n305(c)
    }
    static func n257(_ c: Projection) -> AnyView {
        n258(c)
    }
    static func n258(_ c: Projection) -> AnyView {
        AnyView(n259(c).padding())
    }
    static func n259(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n260(c)
            n303(c)
        })
    }
    static func n260(_ c: Projection) -> AnyView {
        n261(c)
    }
    static func n261(_ c: Projection) -> AnyView {
        AnyView(n262(c).padding())
    }
    static func n262(_ c: Projection) -> AnyView {
        n263(c)
    }
    static func n263(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n264(c)
            n267(c)
        })
    }
    static func n264(_ c: Projection) -> AnyView {
        n265(c)
    }
    static func n265(_ c: Projection) -> AnyView {
        n266(c)
    }
    static func n266(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n267(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n268(c)
            n300(c)
        })
    }
    static func n268(_ c: Projection) -> AnyView {
        n269(c)
    }
    static func n269(_ c: Projection) -> AnyView {
        n270(c)
    }
    static func n270(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n271(c)
            n277(c)
            n281(c)
        })
    }
    static func n271(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n272(c))
    }
    static func n272(_ c: Projection) -> AnyView {
        n273(c)
    }
    static func n273(_ c: Projection) -> AnyView {
        n274(c)
    }
    static func n274(_ c: Projection) -> AnyView {
        AnyView(n275(c).fixedSize())
    }
    static func n275(_ c: Projection) -> AnyView {
        n276(c)
    }
    static func n276(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n277(_ c: Projection) -> AnyView {
        c.first("AgentCell.277", true) ? n278(c) : AnyView(EmptyView())
    }
    static func n278(_ c: Projection) -> AnyView {
        n279(c)
    }
    static func n279(_ c: Projection) -> AnyView {
        AnyView(n280(c).padding())
    }
    static func n280(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n281(_ c: Projection) -> AnyView {
        c.first("AgentCell.281", true) ? n282(c) : AnyView(EmptyView())
    }
    static func n282(_ c: Projection) -> AnyView {
        AnyView(Group {
            n283(c)
            n284(c)
        })
    }
    static func n283(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n284(_ c: Projection) -> AnyView {
        n285(c)
    }
    static func n285(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n286(c)
            n289(c)
            n292(c)
        })
    }
    static func n286(_ c: Projection) -> AnyView {
        c.first("AgentCell.286", true) ? n287(c) : AnyView(EmptyView())
    }
    static func n287(_ c: Projection) -> AnyView {
        n288(c)
    }
    static func n288(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n289(_ c: Projection) -> AnyView {
        c.first("AgentCell.289", true) ? n290(c) : AnyView(EmptyView())
    }
    static func n290(_ c: Projection) -> AnyView {
        AnyView(n291(c).padding())
    }
    static func n291(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n292(_ c: Projection) -> AnyView {
        c.first("AgentCell.292", true) ? n293(c) : n298(c)
    }
    static func n293(_ c: Projection) -> AnyView {
        c.first("AgentCell.293", true) ? n294(c) : n296(c)
    }
    static func n294(_ c: Projection) -> AnyView {
        AnyView(n295(c).padding())
    }
    static func n295(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n296(_ c: Projection) -> AnyView {
        AnyView(n297(c).padding())
    }
    static func n297(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n298(_ c: Projection) -> AnyView {
        n299(c)
    }
    static func n299(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n300(_ c: Projection) -> AnyView {
        c.first("AgentCell.300", true) ? n301(c) : AnyView(EmptyView())
    }
    static func n301(_ c: Projection) -> AnyView {
        n302(c)
    }
    static func n302(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n303(_ c: Projection) -> AnyView {
        c.first("AgentCell.303", true) ? n304(c) : AnyView(EmptyView())
    }
    static func n304(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n305(_ c: Projection) -> AnyView {
        AnyView(n306(c).padding())
    }
    static func n306(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n307(c)
            n350(c)
        })
    }
    static func n307(_ c: Projection) -> AnyView {
        n308(c)
    }
    static func n308(_ c: Projection) -> AnyView {
        AnyView(n309(c).padding())
    }
    static func n309(_ c: Projection) -> AnyView {
        n310(c)
    }
    static func n310(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n311(c)
            n314(c)
        })
    }
    static func n311(_ c: Projection) -> AnyView {
        n312(c)
    }
    static func n312(_ c: Projection) -> AnyView {
        n313(c)
    }
    static func n313(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n314(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n315(c)
            n347(c)
        })
    }
    static func n315(_ c: Projection) -> AnyView {
        n316(c)
    }
    static func n316(_ c: Projection) -> AnyView {
        n317(c)
    }
    static func n317(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n318(c)
            n324(c)
            n328(c)
        })
    }
    static func n318(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n319(c))
    }
    static func n319(_ c: Projection) -> AnyView {
        n320(c)
    }
    static func n320(_ c: Projection) -> AnyView {
        n321(c)
    }
    static func n321(_ c: Projection) -> AnyView {
        AnyView(n322(c).fixedSize())
    }
    static func n322(_ c: Projection) -> AnyView {
        n323(c)
    }
    static func n323(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n324(_ c: Projection) -> AnyView {
        c.first("AgentCell.324", true) ? n325(c) : AnyView(EmptyView())
    }
    static func n325(_ c: Projection) -> AnyView {
        n326(c)
    }
    static func n326(_ c: Projection) -> AnyView {
        AnyView(n327(c).padding())
    }
    static func n327(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n328(_ c: Projection) -> AnyView {
        c.first("AgentCell.328", true) ? n329(c) : AnyView(EmptyView())
    }
    static func n329(_ c: Projection) -> AnyView {
        AnyView(Group {
            n330(c)
            n331(c)
        })
    }
    static func n330(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n331(_ c: Projection) -> AnyView {
        n332(c)
    }
    static func n332(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n333(c)
            n336(c)
            n339(c)
        })
    }
    static func n333(_ c: Projection) -> AnyView {
        c.first("AgentCell.333", true) ? n334(c) : AnyView(EmptyView())
    }
    static func n334(_ c: Projection) -> AnyView {
        n335(c)
    }
    static func n335(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n336(_ c: Projection) -> AnyView {
        c.first("AgentCell.336", true) ? n337(c) : AnyView(EmptyView())
    }
    static func n337(_ c: Projection) -> AnyView {
        AnyView(n338(c).padding())
    }
    static func n338(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n339(_ c: Projection) -> AnyView {
        c.first("AgentCell.339", true) ? n340(c) : n345(c)
    }
    static func n340(_ c: Projection) -> AnyView {
        c.first("AgentCell.340", true) ? n341(c) : n343(c)
    }
    static func n341(_ c: Projection) -> AnyView {
        AnyView(n342(c).padding())
    }
    static func n342(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n343(_ c: Projection) -> AnyView {
        AnyView(n344(c).padding())
    }
    static func n344(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n345(_ c: Projection) -> AnyView {
        n346(c)
    }
    static func n346(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n347(_ c: Projection) -> AnyView {
        c.first("AgentCell.347", true) ? n348(c) : AnyView(EmptyView())
    }
    static func n348(_ c: Projection) -> AnyView {
        n349(c)
    }
    static func n349(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n350(_ c: Projection) -> AnyView {
        c.first("AgentCell.350", true) ? n351(c) : AnyView(EmptyView())
    }
    static func n351(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n352(_ c: Projection) -> AnyView {
        n353(c)
    }
    static func n353(_ c: Projection) -> AnyView {
        n354(c)
    }
    static func n354(_ c: Projection) -> AnyView {
        n355(c)
    }
    static func n355(_ c: Projection) -> AnyView {
        AnyView(Group {
            n356(c)
        })
    }
    static func n356(_ c: Projection) -> AnyView {
        c.first("AgentCell.356", true) ? n357(c) : n600(c)
    }
    static func n357(_ c: Projection) -> AnyView {
        c.first("AgentCell.357", true) ? n358(c) : n480(c)
    }
    static func n358(_ c: Projection) -> AnyView {
        c.first("AgentCell.358", true) ? n359(c) : n420(c)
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
        AnyView(NavigationLink(destination: EmptyView()) { n363(c) }.disabled(true))
    }
    static func n363(_ c: Projection) -> AnyView {
        n364(c)
    }
    static func n364(_ c: Projection) -> AnyView {
        n365(c)
    }
    static func n365(_ c: Projection) -> AnyView {
        n366(c)
    }
    static func n366(_ c: Projection) -> AnyView {
        AnyView(n367(c).overlay { n414(c) })
    }
    static func n367(_ c: Projection) -> AnyView {
        AnyView(n368(c).padding())
    }
    static func n368(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n369(c)
            n412(c)
        })
    }
    static func n369(_ c: Projection) -> AnyView {
        n370(c)
    }
    static func n370(_ c: Projection) -> AnyView {
        AnyView(n371(c).padding())
    }
    static func n371(_ c: Projection) -> AnyView {
        n372(c)
    }
    static func n372(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n373(c)
            n376(c)
        })
    }
    static func n373(_ c: Projection) -> AnyView {
        n374(c)
    }
    static func n374(_ c: Projection) -> AnyView {
        n375(c)
    }
    static func n375(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n376(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n377(c)
            n409(c)
        })
    }
    static func n377(_ c: Projection) -> AnyView {
        n378(c)
    }
    static func n378(_ c: Projection) -> AnyView {
        n379(c)
    }
    static func n379(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n380(c)
            n386(c)
            n390(c)
        })
    }
    static func n380(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n381(c))
    }
    static func n381(_ c: Projection) -> AnyView {
        n382(c)
    }
    static func n382(_ c: Projection) -> AnyView {
        n383(c)
    }
    static func n383(_ c: Projection) -> AnyView {
        AnyView(n384(c).fixedSize())
    }
    static func n384(_ c: Projection) -> AnyView {
        n385(c)
    }
    static func n385(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n386(_ c: Projection) -> AnyView {
        c.first("AgentCell.386", true) ? n387(c) : AnyView(EmptyView())
    }
    static func n387(_ c: Projection) -> AnyView {
        n388(c)
    }
    static func n388(_ c: Projection) -> AnyView {
        AnyView(n389(c).padding())
    }
    static func n389(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n390(_ c: Projection) -> AnyView {
        c.first("AgentCell.390", true) ? n391(c) : AnyView(EmptyView())
    }
    static func n391(_ c: Projection) -> AnyView {
        AnyView(Group {
            n392(c)
            n393(c)
        })
    }
    static func n392(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n393(_ c: Projection) -> AnyView {
        n394(c)
    }
    static func n394(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n395(c)
            n398(c)
            n401(c)
        })
    }
    static func n395(_ c: Projection) -> AnyView {
        c.first("AgentCell.395", true) ? n396(c) : AnyView(EmptyView())
    }
    static func n396(_ c: Projection) -> AnyView {
        n397(c)
    }
    static func n397(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n398(_ c: Projection) -> AnyView {
        c.first("AgentCell.398", true) ? n399(c) : AnyView(EmptyView())
    }
    static func n399(_ c: Projection) -> AnyView {
        AnyView(n400(c).padding())
    }
    static func n400(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n401(_ c: Projection) -> AnyView {
        c.first("AgentCell.401", true) ? n402(c) : n407(c)
    }
    static func n402(_ c: Projection) -> AnyView {
        c.first("AgentCell.402", true) ? n403(c) : n405(c)
    }
    static func n403(_ c: Projection) -> AnyView {
        AnyView(n404(c).padding())
    }
    static func n404(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n405(_ c: Projection) -> AnyView {
        AnyView(n406(c).padding())
    }
    static func n406(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n407(_ c: Projection) -> AnyView {
        n408(c)
    }
    static func n408(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n409(_ c: Projection) -> AnyView {
        c.first("AgentCell.409", true) ? n410(c) : AnyView(EmptyView())
    }
    static func n410(_ c: Projection) -> AnyView {
        n411(c)
    }
    static func n411(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n412(_ c: Projection) -> AnyView {
        c.first("AgentCell.412", true) ? n413(c) : AnyView(EmptyView())
    }
    static func n413(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n414(_ c: Projection) -> AnyView {
        n415(c)
    }
    static func n415(_ c: Projection) -> AnyView {
        n416(c)
    }
    static func n416(_ c: Projection) -> AnyView {
        n417(c)
    }
    static func n417(_ c: Projection) -> AnyView {
        AnyView(n418(c).padding())
    }
    static func n418(_ c: Projection) -> AnyView {
        AnyView(n419(c).padding())
    }
    static func n419(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n420(_ c: Projection) -> AnyView {
        n421(c)
    }
    static func n421(_ c: Projection) -> AnyView {
        n422(c)
    }
    static func n422(_ c: Projection) -> AnyView {
        AnyView(NavigationLink(destination: EmptyView()) { n423(c) }.disabled(true))
    }
    static func n423(_ c: Projection) -> AnyView {
        n424(c)
    }
    static func n424(_ c: Projection) -> AnyView {
        n425(c)
    }
    static func n425(_ c: Projection) -> AnyView {
        n426(c)
    }
    static func n426(_ c: Projection) -> AnyView {
        AnyView(n427(c).overlay { n474(c) })
    }
    static func n427(_ c: Projection) -> AnyView {
        AnyView(n428(c).padding())
    }
    static func n428(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n429(c)
            n472(c)
        })
    }
    static func n429(_ c: Projection) -> AnyView {
        n430(c)
    }
    static func n430(_ c: Projection) -> AnyView {
        AnyView(n431(c).padding())
    }
    static func n431(_ c: Projection) -> AnyView {
        n432(c)
    }
    static func n432(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n433(c)
            n436(c)
        })
    }
    static func n433(_ c: Projection) -> AnyView {
        n434(c)
    }
    static func n434(_ c: Projection) -> AnyView {
        n435(c)
    }
    static func n435(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n436(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n437(c)
            n469(c)
        })
    }
    static func n437(_ c: Projection) -> AnyView {
        n438(c)
    }
    static func n438(_ c: Projection) -> AnyView {
        n439(c)
    }
    static func n439(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n440(c)
            n446(c)
            n450(c)
        })
    }
    static func n440(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n441(c))
    }
    static func n441(_ c: Projection) -> AnyView {
        n442(c)
    }
    static func n442(_ c: Projection) -> AnyView {
        n443(c)
    }
    static func n443(_ c: Projection) -> AnyView {
        AnyView(n444(c).fixedSize())
    }
    static func n444(_ c: Projection) -> AnyView {
        n445(c)
    }
    static func n445(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n446(_ c: Projection) -> AnyView {
        c.first("AgentCell.446", true) ? n447(c) : AnyView(EmptyView())
    }
    static func n447(_ c: Projection) -> AnyView {
        n448(c)
    }
    static func n448(_ c: Projection) -> AnyView {
        AnyView(n449(c).padding())
    }
    static func n449(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n450(_ c: Projection) -> AnyView {
        c.first("AgentCell.450", true) ? n451(c) : AnyView(EmptyView())
    }
    static func n451(_ c: Projection) -> AnyView {
        AnyView(Group {
            n452(c)
            n453(c)
        })
    }
    static func n452(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n453(_ c: Projection) -> AnyView {
        n454(c)
    }
    static func n454(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n455(c)
            n458(c)
            n461(c)
        })
    }
    static func n455(_ c: Projection) -> AnyView {
        c.first("AgentCell.455", true) ? n456(c) : AnyView(EmptyView())
    }
    static func n456(_ c: Projection) -> AnyView {
        n457(c)
    }
    static func n457(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n458(_ c: Projection) -> AnyView {
        c.first("AgentCell.458", true) ? n459(c) : AnyView(EmptyView())
    }
    static func n459(_ c: Projection) -> AnyView {
        AnyView(n460(c).padding())
    }
    static func n460(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n461(_ c: Projection) -> AnyView {
        c.first("AgentCell.461", true) ? n462(c) : n467(c)
    }
    static func n462(_ c: Projection) -> AnyView {
        c.first("AgentCell.462", true) ? n463(c) : n465(c)
    }
    static func n463(_ c: Projection) -> AnyView {
        AnyView(n464(c).padding())
    }
    static func n464(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n465(_ c: Projection) -> AnyView {
        AnyView(n466(c).padding())
    }
    static func n466(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n467(_ c: Projection) -> AnyView {
        n468(c)
    }
    static func n468(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n469(_ c: Projection) -> AnyView {
        c.first("AgentCell.469", true) ? n470(c) : AnyView(EmptyView())
    }
    static func n470(_ c: Projection) -> AnyView {
        n471(c)
    }
    static func n471(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n472(_ c: Projection) -> AnyView {
        c.first("AgentCell.472", true) ? n473(c) : AnyView(EmptyView())
    }
    static func n473(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n474(_ c: Projection) -> AnyView {
        n475(c)
    }
    static func n475(_ c: Projection) -> AnyView {
        n476(c)
    }
    static func n476(_ c: Projection) -> AnyView {
        n477(c)
    }
    static func n477(_ c: Projection) -> AnyView {
        AnyView(n478(c).padding())
    }
    static func n478(_ c: Projection) -> AnyView {
        AnyView(n479(c).padding())
    }
    static func n479(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n480(_ c: Projection) -> AnyView {
        c.first("AgentCell.480", true) ? n481(c) : n541(c)
    }
    static func n481(_ c: Projection) -> AnyView {
        n482(c)
    }
    static func n482(_ c: Projection) -> AnyView {
        n483(c)
    }
    static func n483(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n484(c) }.disabled(true))
    }
    static func n484(_ c: Projection) -> AnyView {
        n485(c)
    }
    static func n485(_ c: Projection) -> AnyView {
        n486(c)
    }
    static func n486(_ c: Projection) -> AnyView {
        n487(c)
    }
    static func n487(_ c: Projection) -> AnyView {
        AnyView(n488(c).overlay { n535(c) })
    }
    static func n488(_ c: Projection) -> AnyView {
        AnyView(n489(c).padding())
    }
    static func n489(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n490(c)
            n533(c)
        })
    }
    static func n490(_ c: Projection) -> AnyView {
        n491(c)
    }
    static func n491(_ c: Projection) -> AnyView {
        AnyView(n492(c).padding())
    }
    static func n492(_ c: Projection) -> AnyView {
        n493(c)
    }
    static func n493(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n494(c)
            n497(c)
        })
    }
    static func n494(_ c: Projection) -> AnyView {
        n495(c)
    }
    static func n495(_ c: Projection) -> AnyView {
        n496(c)
    }
    static func n496(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n497(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n498(c)
            n530(c)
        })
    }
    static func n498(_ c: Projection) -> AnyView {
        n499(c)
    }
    static func n499(_ c: Projection) -> AnyView {
        n500(c)
    }
    static func n500(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n501(c)
            n507(c)
            n511(c)
        })
    }
    static func n501(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n502(c))
    }
    static func n502(_ c: Projection) -> AnyView {
        n503(c)
    }
    static func n503(_ c: Projection) -> AnyView {
        n504(c)
    }
    static func n504(_ c: Projection) -> AnyView {
        AnyView(n505(c).fixedSize())
    }
    static func n505(_ c: Projection) -> AnyView {
        n506(c)
    }
    static func n506(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n507(_ c: Projection) -> AnyView {
        c.first("AgentCell.507", true) ? n508(c) : AnyView(EmptyView())
    }
    static func n508(_ c: Projection) -> AnyView {
        n509(c)
    }
    static func n509(_ c: Projection) -> AnyView {
        AnyView(n510(c).padding())
    }
    static func n510(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n511(_ c: Projection) -> AnyView {
        c.first("AgentCell.511", true) ? n512(c) : AnyView(EmptyView())
    }
    static func n512(_ c: Projection) -> AnyView {
        AnyView(Group {
            n513(c)
            n514(c)
        })
    }
    static func n513(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n514(_ c: Projection) -> AnyView {
        n515(c)
    }
    static func n515(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n516(c)
            n519(c)
            n522(c)
        })
    }
    static func n516(_ c: Projection) -> AnyView {
        c.first("AgentCell.516", true) ? n517(c) : AnyView(EmptyView())
    }
    static func n517(_ c: Projection) -> AnyView {
        n518(c)
    }
    static func n518(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n519(_ c: Projection) -> AnyView {
        c.first("AgentCell.519", true) ? n520(c) : AnyView(EmptyView())
    }
    static func n520(_ c: Projection) -> AnyView {
        AnyView(n521(c).padding())
    }
    static func n521(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n522(_ c: Projection) -> AnyView {
        c.first("AgentCell.522", true) ? n523(c) : n528(c)
    }
    static func n523(_ c: Projection) -> AnyView {
        c.first("AgentCell.523", true) ? n524(c) : n526(c)
    }
    static func n524(_ c: Projection) -> AnyView {
        AnyView(n525(c).padding())
    }
    static func n525(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n526(_ c: Projection) -> AnyView {
        AnyView(n527(c).padding())
    }
    static func n527(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n528(_ c: Projection) -> AnyView {
        n529(c)
    }
    static func n529(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n530(_ c: Projection) -> AnyView {
        c.first("AgentCell.530", true) ? n531(c) : AnyView(EmptyView())
    }
    static func n531(_ c: Projection) -> AnyView {
        n532(c)
    }
    static func n532(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n533(_ c: Projection) -> AnyView {
        c.first("AgentCell.533", true) ? n534(c) : AnyView(EmptyView())
    }
    static func n534(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n535(_ c: Projection) -> AnyView {
        n536(c)
    }
    static func n536(_ c: Projection) -> AnyView {
        n537(c)
    }
    static func n537(_ c: Projection) -> AnyView {
        n538(c)
    }
    static func n538(_ c: Projection) -> AnyView {
        AnyView(n539(c).padding())
    }
    static func n539(_ c: Projection) -> AnyView {
        AnyView(n540(c).padding())
    }
    static func n540(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n541(_ c: Projection) -> AnyView {
        n542(c)
    }
    static func n542(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n543(c) }.disabled(true))
    }
    static func n543(_ c: Projection) -> AnyView {
        n544(c)
    }
    static func n544(_ c: Projection) -> AnyView {
        n545(c)
    }
    static func n545(_ c: Projection) -> AnyView {
        n546(c)
    }
    static func n546(_ c: Projection) -> AnyView {
        AnyView(n547(c).overlay { n594(c) })
    }
    static func n547(_ c: Projection) -> AnyView {
        AnyView(n548(c).padding())
    }
    static func n548(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n549(c)
            n592(c)
        })
    }
    static func n549(_ c: Projection) -> AnyView {
        n550(c)
    }
    static func n550(_ c: Projection) -> AnyView {
        AnyView(n551(c).padding())
    }
    static func n551(_ c: Projection) -> AnyView {
        n552(c)
    }
    static func n552(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n553(c)
            n556(c)
        })
    }
    static func n553(_ c: Projection) -> AnyView {
        n554(c)
    }
    static func n554(_ c: Projection) -> AnyView {
        n555(c)
    }
    static func n555(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n556(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n557(c)
            n589(c)
        })
    }
    static func n557(_ c: Projection) -> AnyView {
        n558(c)
    }
    static func n558(_ c: Projection) -> AnyView {
        n559(c)
    }
    static func n559(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n560(c)
            n566(c)
            n570(c)
        })
    }
    static func n560(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n561(c))
    }
    static func n561(_ c: Projection) -> AnyView {
        n562(c)
    }
    static func n562(_ c: Projection) -> AnyView {
        n563(c)
    }
    static func n563(_ c: Projection) -> AnyView {
        AnyView(n564(c).fixedSize())
    }
    static func n564(_ c: Projection) -> AnyView {
        n565(c)
    }
    static func n565(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n566(_ c: Projection) -> AnyView {
        c.first("AgentCell.566", true) ? n567(c) : AnyView(EmptyView())
    }
    static func n567(_ c: Projection) -> AnyView {
        n568(c)
    }
    static func n568(_ c: Projection) -> AnyView {
        AnyView(n569(c).padding())
    }
    static func n569(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n570(_ c: Projection) -> AnyView {
        c.first("AgentCell.570", true) ? n571(c) : AnyView(EmptyView())
    }
    static func n571(_ c: Projection) -> AnyView {
        AnyView(Group {
            n572(c)
            n573(c)
        })
    }
    static func n572(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n573(_ c: Projection) -> AnyView {
        n574(c)
    }
    static func n574(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n575(c)
            n578(c)
            n581(c)
        })
    }
    static func n575(_ c: Projection) -> AnyView {
        c.first("AgentCell.575", true) ? n576(c) : AnyView(EmptyView())
    }
    static func n576(_ c: Projection) -> AnyView {
        n577(c)
    }
    static func n577(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n578(_ c: Projection) -> AnyView {
        c.first("AgentCell.578", true) ? n579(c) : AnyView(EmptyView())
    }
    static func n579(_ c: Projection) -> AnyView {
        AnyView(n580(c).padding())
    }
    static func n580(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n581(_ c: Projection) -> AnyView {
        c.first("AgentCell.581", true) ? n582(c) : n587(c)
    }
    static func n582(_ c: Projection) -> AnyView {
        c.first("AgentCell.582", true) ? n583(c) : n585(c)
    }
    static func n583(_ c: Projection) -> AnyView {
        AnyView(n584(c).padding())
    }
    static func n584(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n585(_ c: Projection) -> AnyView {
        AnyView(n586(c).padding())
    }
    static func n586(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n587(_ c: Projection) -> AnyView {
        n588(c)
    }
    static func n588(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n589(_ c: Projection) -> AnyView {
        c.first("AgentCell.589", true) ? n590(c) : AnyView(EmptyView())
    }
    static func n590(_ c: Projection) -> AnyView {
        n591(c)
    }
    static func n591(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n592(_ c: Projection) -> AnyView {
        c.first("AgentCell.592", true) ? n593(c) : AnyView(EmptyView())
    }
    static func n593(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n594(_ c: Projection) -> AnyView {
        n595(c)
    }
    static func n595(_ c: Projection) -> AnyView {
        n596(c)
    }
    static func n596(_ c: Projection) -> AnyView {
        n597(c)
    }
    static func n597(_ c: Projection) -> AnyView {
        AnyView(n598(c).padding())
    }
    static func n598(_ c: Projection) -> AnyView {
        AnyView(n599(c).padding())
    }
    static func n599(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n600(_ c: Projection) -> AnyView {
        c.first("AgentCell.600", true) ? n601(c) : n649(c)
    }
    static func n601(_ c: Projection) -> AnyView {
        n602(c)
    }
    static func n602(_ c: Projection) -> AnyView {
        AnyView(n603(c).padding())
    }
    static func n603(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n604(c)
            n647(c)
        })
    }
    static func n604(_ c: Projection) -> AnyView {
        n605(c)
    }
    static func n605(_ c: Projection) -> AnyView {
        AnyView(n606(c).padding())
    }
    static func n606(_ c: Projection) -> AnyView {
        n607(c)
    }
    static func n607(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n608(c)
            n611(c)
        })
    }
    static func n608(_ c: Projection) -> AnyView {
        n609(c)
    }
    static func n609(_ c: Projection) -> AnyView {
        n610(c)
    }
    static func n610(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n611(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n612(c)
            n644(c)
        })
    }
    static func n612(_ c: Projection) -> AnyView {
        n613(c)
    }
    static func n613(_ c: Projection) -> AnyView {
        n614(c)
    }
    static func n614(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n615(c)
            n621(c)
            n625(c)
        })
    }
    static func n615(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n616(c))
    }
    static func n616(_ c: Projection) -> AnyView {
        n617(c)
    }
    static func n617(_ c: Projection) -> AnyView {
        n618(c)
    }
    static func n618(_ c: Projection) -> AnyView {
        AnyView(n619(c).fixedSize())
    }
    static func n619(_ c: Projection) -> AnyView {
        n620(c)
    }
    static func n620(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n621(_ c: Projection) -> AnyView {
        c.first("AgentCell.621", true) ? n622(c) : AnyView(EmptyView())
    }
    static func n622(_ c: Projection) -> AnyView {
        n623(c)
    }
    static func n623(_ c: Projection) -> AnyView {
        AnyView(n624(c).padding())
    }
    static func n624(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n625(_ c: Projection) -> AnyView {
        c.first("AgentCell.625", true) ? n626(c) : AnyView(EmptyView())
    }
    static func n626(_ c: Projection) -> AnyView {
        AnyView(Group {
            n627(c)
            n628(c)
        })
    }
    static func n627(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n628(_ c: Projection) -> AnyView {
        n629(c)
    }
    static func n629(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n630(c)
            n633(c)
            n636(c)
        })
    }
    static func n630(_ c: Projection) -> AnyView {
        c.first("AgentCell.630", true) ? n631(c) : AnyView(EmptyView())
    }
    static func n631(_ c: Projection) -> AnyView {
        n632(c)
    }
    static func n632(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n633(_ c: Projection) -> AnyView {
        c.first("AgentCell.633", true) ? n634(c) : AnyView(EmptyView())
    }
    static func n634(_ c: Projection) -> AnyView {
        AnyView(n635(c).padding())
    }
    static func n635(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n636(_ c: Projection) -> AnyView {
        c.first("AgentCell.636", true) ? n637(c) : n642(c)
    }
    static func n637(_ c: Projection) -> AnyView {
        c.first("AgentCell.637", true) ? n638(c) : n640(c)
    }
    static func n638(_ c: Projection) -> AnyView {
        AnyView(n639(c).padding())
    }
    static func n639(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n640(_ c: Projection) -> AnyView {
        AnyView(n641(c).padding())
    }
    static func n641(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n642(_ c: Projection) -> AnyView {
        n643(c)
    }
    static func n643(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n644(_ c: Projection) -> AnyView {
        c.first("AgentCell.644", true) ? n645(c) : AnyView(EmptyView())
    }
    static func n645(_ c: Projection) -> AnyView {
        n646(c)
    }
    static func n646(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n647(_ c: Projection) -> AnyView {
        c.first("AgentCell.647", true) ? n648(c) : AnyView(EmptyView())
    }
    static func n648(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n649(_ c: Projection) -> AnyView {
        AnyView(n650(c).padding())
    }
    static func n650(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n651(c)
            n694(c)
        })
    }
    static func n651(_ c: Projection) -> AnyView {
        n652(c)
    }
    static func n652(_ c: Projection) -> AnyView {
        AnyView(n653(c).padding())
    }
    static func n653(_ c: Projection) -> AnyView {
        n654(c)
    }
    static func n654(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n655(c)
            n658(c)
        })
    }
    static func n655(_ c: Projection) -> AnyView {
        n656(c)
    }
    static func n656(_ c: Projection) -> AnyView {
        n657(c)
    }
    static func n657(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n658(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n659(c)
            n691(c)
        })
    }
    static func n659(_ c: Projection) -> AnyView {
        n660(c)
    }
    static func n660(_ c: Projection) -> AnyView {
        n661(c)
    }
    static func n661(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n662(c)
            n668(c)
            n672(c)
        })
    }
    static func n662(_ c: Projection) -> AnyView {
        c.render("TruncationFadeModifier", base: n663(c))
    }
    static func n663(_ c: Projection) -> AnyView {
        n664(c)
    }
    static func n664(_ c: Projection) -> AnyView {
        n665(c)
    }
    static func n665(_ c: Projection) -> AnyView {
        AnyView(n666(c).fixedSize())
    }
    static func n666(_ c: Projection) -> AnyView {
        n667(c)
    }
    static func n667(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n668(_ c: Projection) -> AnyView {
        c.first("AgentCell.668", true) ? n669(c) : AnyView(EmptyView())
    }
    static func n669(_ c: Projection) -> AnyView {
        n670(c)
    }
    static func n670(_ c: Projection) -> AnyView {
        AnyView(n671(c).padding())
    }
    static func n671(_ c: Projection) -> AnyView {
        c.render("AgentMachineBadgeView", slots: [])
    }
    static func n672(_ c: Projection) -> AnyView {
        c.first("AgentCell.672", true) ? n673(c) : AnyView(EmptyView())
    }
    static func n673(_ c: Projection) -> AnyView {
        AnyView(Group {
            n674(c)
            n675(c)
        })
    }
    static func n674(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n675(_ c: Projection) -> AnyView {
        n676(c)
    }
    static func n676(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n677(c)
            n680(c)
            n683(c)
        })
    }
    static func n677(_ c: Projection) -> AnyView {
        c.first("AgentCell.677", true) ? n678(c) : AnyView(EmptyView())
    }
    static func n678(_ c: Projection) -> AnyView {
        n679(c)
    }
    static func n679(_ c: Projection) -> AnyView {
        c.render("AgentStatusGlyph", slots: [])
    }
    static func n680(_ c: Projection) -> AnyView {
        c.first("AgentCell.680", true) ? n681(c) : AnyView(EmptyView())
    }
    static func n681(_ c: Projection) -> AnyView {
        AnyView(n682(c).padding())
    }
    static func n682(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n683(_ c: Projection) -> AnyView {
        c.first("AgentCell.683", true) ? n684(c) : n689(c)
    }
    static func n684(_ c: Projection) -> AnyView {
        c.first("AgentCell.684", true) ? n685(c) : n687(c)
    }
    static func n685(_ c: Projection) -> AnyView {
        AnyView(n686(c).padding())
    }
    static func n686(_ c: Projection) -> AnyView {
        c.render("AgentVoiceCallChip", slots: [])
    }
    static func n687(_ c: Projection) -> AnyView {
        AnyView(n688(c).padding())
    }
    static func n688(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n689(_ c: Projection) -> AnyView {
        n690(c)
    }
    static func n690(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n691(_ c: Projection) -> AnyView {
        c.first("AgentCell.691", true) ? n692(c) : AnyView(EmptyView())
    }
    static func n692(_ c: Projection) -> AnyView {
        n693(c)
    }
    static func n693(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n694(_ c: Projection) -> AnyView {
        c.first("AgentCell.694", true) ? n695(c) : AnyView(EmptyView())
    }
    static func n695(_ c: Projection) -> AnyView {
        c.render("AgentThumbnail", slots: [])
    }
    static func n696(_ c: Projection) -> AnyView {
        c.first("AgentCell.696", true) ? n697(c) : AnyView(EmptyView())
    }
    static func n697(_ c: Projection) -> AnyView {
        c.render("HoverFadingDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview48: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentCell")
    }
}
#endif
