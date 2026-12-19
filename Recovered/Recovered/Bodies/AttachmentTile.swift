// cursor_ios.AttachmentTile / Body 0x4b510c0 / getter 0x100ae7378 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected214 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.0", true) ? n1(c) : n116(c)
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
        AnyView(n7(c).overlay { n108(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).overlay(alignment: .topTrailing) { n85(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).overlay { n84(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).frame(width: 80.0, height: 80.0, alignment: .center).clipped().contentShape(Rectangle()).onTapGesture { c.files?.previewURL = c.item?.url })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.11", false) ? n12(c) : n36(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.12", false) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).overlay { n30(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n19(c)
            n29(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.19", true) ? n20(c) : n28(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Group {
            n21(c)
            n27(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).overlay { n24(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("ArtifactPlayBadge", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.30", true) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).padding())
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).padding())
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).padding())
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.36", false) ? n37(c) : n58(c)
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
        AnyView(VStack {
            n41(c)
            n53(c)
            n54(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).overlay { n52(c) })
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Group {
            n47(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.47", true) ? n48(c) : n51(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(Spacer())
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
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.58", true) ? n59(c) : n80(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.59", true) ? n60(c) : n77(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n62(c)
            n72(c)
        })
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.62", true) ? n63(c) : n71(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(Group {
            n64(c)
            n70(c)
        })
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        AnyView(n66(c).overlay { n67(c) })
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n72(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.72", true) ? n73(c) : AnyView(EmptyView())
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
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(n81(c).overlay { n82(c) })
    }
    static func n81(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 13.0)))
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n85(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.85", true) ? n86(c) : AnyView(EmptyView())
    }
    static func n86(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.86", true) ? n87(c) : n98(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(n89(c).padding())
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.removeAttachment() }) { n91(c) })
    }
    static func n91(_ c: Projection) -> AnyView {
        AnyView(n92(c).overlay { n97(c) })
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
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n97(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(n99(c).padding())
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.removeAttachment() }) { n101(c) })
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(n102(c).overlay { n107(c) })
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
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n108(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.108", true) ? n109(c) : AnyView(EmptyView())
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        n111(c)
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n112(c)
            n113(c)
        })
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        AnyView(n121(c).overlay { n222(c) })
    }
    static func n121(_ c: Projection) -> AnyView {
        AnyView(n122(c).overlay(alignment: .topTrailing) { n199(c) })
    }
    static func n122(_ c: Projection) -> AnyView {
        AnyView(n123(c).overlay { n198(c) })
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        AnyView(n125(c).frame(width: 80.0, height: 80.0, alignment: .center).clipped().contentShape(Rectangle()).onTapGesture { c.files?.previewURL = c.item?.url })
    }
    static func n125(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.125", false) ? n126(c) : n150(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.126", false) ? n127(c) : n130(c)
    }
    static func n127(_ c: Projection) -> AnyView {
        n128(c)
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
    }
    static func n129(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n130(_ c: Projection) -> AnyView {
        AnyView(n131(c).overlay { n144(c) })
    }
    static func n131(_ c: Projection) -> AnyView {
        n132(c)
    }
    static func n132(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n133(c)
            n143(c)
        })
    }
    static func n133(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.133", true) ? n134(c) : n142(c)
    }
    static func n134(_ c: Projection) -> AnyView {
        AnyView(Group {
            n135(c)
            n141(c)
        })
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        AnyView(n137(c).overlay { n138(c) })
    }
    static func n137(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        n140(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n141(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n142(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n143(_ c: Projection) -> AnyView {
        c.render("ArtifactPlayBadge", slots: [])
    }
    static func n144(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.144", true) ? n145(c) : AnyView(EmptyView())
    }
    static func n145(_ c: Projection) -> AnyView {
        AnyView(n146(c).padding())
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        AnyView(n148(c).padding())
    }
    static func n148(_ c: Projection) -> AnyView {
        AnyView(n149(c).padding())
    }
    static func n149(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
    static func n150(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.150", false) ? n151(c) : n172(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        n152(c)
    }
    static func n152(_ c: Projection) -> AnyView {
        n153(c)
    }
    static func n153(_ c: Projection) -> AnyView {
        AnyView(n154(c).padding())
    }
    static func n154(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n155(c)
            n167(c)
            n168(c)
        })
    }
    static func n155(_ c: Projection) -> AnyView {
        n156(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        n157(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        AnyView(n158(c).overlay { n166(c) })
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        AnyView(Group {
            n161(c)
        })
    }
    static func n161(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.161", true) ? n162(c) : n165(c)
    }
    static func n162(_ c: Projection) -> AnyView {
        n163(c)
    }
    static func n163(_ c: Projection) -> AnyView {
        n164(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n165(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n166(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n167(_ c: Projection) -> AnyView {
        AnyView(Spacer())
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
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
    static func n172(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.172", true) ? n173(c) : n194(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.173", true) ? n174(c) : n191(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        n175(c)
    }
    static func n175(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n176(c)
            n186(c)
        })
    }
    static func n176(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.176", true) ? n177(c) : n185(c)
    }
    static func n177(_ c: Projection) -> AnyView {
        AnyView(Group {
            n178(c)
            n184(c)
        })
    }
    static func n178(_ c: Projection) -> AnyView {
        n179(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        AnyView(n180(c).overlay { n181(c) })
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n181(_ c: Projection) -> AnyView {
        n182(c)
    }
    static func n182(_ c: Projection) -> AnyView {
        n183(c)
    }
    static func n183(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n184(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n185(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n186(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.186", true) ? n187(c) : AnyView(EmptyView())
    }
    static func n187(_ c: Projection) -> AnyView {
        n188(c)
    }
    static func n188(_ c: Projection) -> AnyView {
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        n190(c)
    }
    static func n190(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        n193(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        c.thumbnail()
    }
    static func n194(_ c: Projection) -> AnyView {
        AnyView(n195(c).overlay { n196(c) })
    }
    static func n195(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n196(_ c: Projection) -> AnyView {
        n197(c)
    }
    static func n197(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 13.0)))
    }
    static func n198(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n199(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.199", true) ? n200(c) : AnyView(EmptyView())
    }
    static func n200(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.200", true) ? n201(c) : n212(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        n202(c)
    }
    static func n202(_ c: Projection) -> AnyView {
        AnyView(n203(c).padding())
    }
    static func n203(_ c: Projection) -> AnyView {
        n204(c)
    }
    static func n204(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.removeAttachment() }) { n205(c) })
    }
    static func n205(_ c: Projection) -> AnyView {
        AnyView(n206(c).overlay { n211(c) })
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
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n211(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n212(_ c: Projection) -> AnyView {
        AnyView(n213(c).padding())
    }
    static func n213(_ c: Projection) -> AnyView {
        n214(c)
    }
    static func n214(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.removeAttachment() }) { n215(c) })
    }
    static func n215(_ c: Projection) -> AnyView {
        AnyView(n216(c).overlay { n221(c) })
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
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n221(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n222(_ c: Projection) -> AnyView {
        c.first("AttachmentTile.222", true) ? n223(c) : AnyView(EmptyView())
    }
    static func n223(_ c: Projection) -> AnyView {
        n224(c)
    }
    static func n224(_ c: Projection) -> AnyView {
        n225(c)
    }
    static func n225(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n226(c)
            n227(c)
        })
    }
    static func n226(_ c: Projection) -> AnyView {
        AnyView(Color.clear.allowsHitTesting(false))
    }
    static func n227(_ c: Projection) -> AnyView {
        n228(c)
    }
    static func n228(_ c: Projection) -> AnyView {
        n229(c)
    }
    static func n229(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.item?.name ?? "").lineLimit(1))
    }
}

#if DEBUG
struct BodyPreview214: PreviewProvider {
    static var previews: some View {
        Projection().start("AttachmentTile")
    }
}
#endif
