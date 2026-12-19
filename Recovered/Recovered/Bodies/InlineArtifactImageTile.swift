// MarkdownRendering.InlineArtifactImageTile / Body 0x4c6bd68 / getter 0x1018f10e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected493 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.0", false) ? n1(c) : n3(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        c.render("AdaptiveInlineMediaFrame", slots: [n8(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.8", true) ? n9(c) : n29(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.9", true) ? n10(c) : n22(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.10", false) ? n11(c) : n15(c)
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
        c.placeholder("Image")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n16(c), n19(c)])
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).overlay { n18(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).overlay { n21(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.22", true) ? n23(c) : n26(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).overlay { n25(c) })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).overlay { n28(c) })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.29", true) ? n30(c) : n56(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.30", true) ? n31(c) : n46(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).overlay { n33(c) })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).buttonStyle(.plain))
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n36(c) }.disabled(true))
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(n37(c).background { n45(c) })
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).padding())
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n41(c)
            n42(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n43(c)
            n44(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n44(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(n47(c).overlay { n48(c) })
    }
    static func n47(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).padding())
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n50(c)
            n52(c)
        })
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(n57(c).overlay { n58(c) })
    }
    static func n57(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).padding())
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n60(c)
            n62(c)
        })
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("InlineArtifactImageTile.62", true) ? n63(c) : AnyView(EmptyView())
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview493: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineArtifactImageTile")
    }
}
#endif
