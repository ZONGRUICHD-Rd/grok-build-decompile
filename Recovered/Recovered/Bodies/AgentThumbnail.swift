// cursor_ios.AgentThumbnail / Body 0x4b03740 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected67 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.0", false) ? n1(c) : n47(c)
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
        AnyView(n5(c).overlay { n43(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).overlay { n42(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).overlay { n10(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.10", false) ? n11(c) : n21(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.11", true) ? n12(c) : n13(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ArtifactImageView", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n19(c)
            n20(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n23(c)
            n33(c)
        })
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
        AnyView(Group {
            n27(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.28", true) ? n29(c) : n32(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n30(c)
            n31(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("DiffStatBlocks", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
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
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).fixedSize())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).foregroundStyle(Color("IconLuminous")))
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.47", true) ? n48(c) : AnyView(EmptyView())
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.48", true) ? n49(c) : n81(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.49", true) ? n50(c) : n74(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.50", true) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("AgentThumbnail.51", true) ? n52(c) : n61(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).overlay { n60(c) })
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).overlay { n59(c) })
    }
    static func n58(_ c: Projection) -> AnyView {
        c.render("ArtifactImageView", slots: [])
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("DesktopPreviewTitleBar", slots: [])
    }
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).overlay { n73(c) })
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
        AnyView(n68(c).padding())
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(n69(c).padding())
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(n71(c).fixedSize())
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n73(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).overlay { n80(c) })
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("ArtifactImageView", slots: [])
    }
    static func n80(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(n84(c).overlay { n95(c) })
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
        AnyView(n88(c).padding())
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(n89(c).padding())
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n91(c)
            n93(c)
        })
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n93(_ c: Projection) -> AnyView {
        n94(c)
    }
    static func n94(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n95(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview67: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentThumbnail")
    }
}
#endif
