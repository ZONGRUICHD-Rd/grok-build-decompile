// ArtifactMedia.ArtifactThumbnailTile / Body 0x4c7647c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected508 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n68(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n7(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.7", false) ? n8(c) : n37(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.8", true) ? n9(c) : n22(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.9", true) ? n10(c) : n19(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n18(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n12(c), n15(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).overlay { n14(c) })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).overlay { n17(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("ArtifactPlayBadge", slots: [])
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
        c.first("ArtifactThumbnailTile.22", true) ? n23(c) : n33(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).overlay { n25(c) })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).background { n32(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n30(c)
            n31(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).overlay { n35(c) })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.37", true) ? n38(c) : n64(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.38", true) ? n39(c) : n50(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.39", false) ? n40(c) : n43(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n44(c), n47(c)])
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).overlay { n46(c) })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).overlay { n49(c) })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("ArtifactThumbnailTile.50", true) ? n51(c) : n54(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(n52(c).overlay { n53(c) })
    }
    static func n52(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).overlay { n56(c) })
    }
    static func n55(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(n57(c).background { n63(c) })
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).padding())
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).padding())
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n61(c)
            n62(c)
        })
    }
    static func n61(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n62(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n63(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(n65(c).overlay { n66(c) })
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n68(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview508: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactThumbnailTile")
    }
}
#endif
