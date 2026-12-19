// MarkdownRendering.MarkdownMediaTile / Body 0x4c6b910 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected490 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MarkdownMediaTile.0", true) ? n1(c) : n23(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("MarkdownMediaTile.1", true) ? n2(c) : n10(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MarkdownMediaTile.2", true) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("InlineRemoteSizedImage", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).overlay { n9(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("InlineRemoteImageTile", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MarkdownMediaTile.10", true) ? n11(c) : n17(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).overlay { n16(c) })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("InlineArtifactImageTile", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).overlay { n22(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("InlineArtifactVideoTile", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).overlay { n40(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).overlay { n30(c) })
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).overlay { n32(c) })
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n34(c)
            n36(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("MarkdownMediaTile.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview490: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkdownMediaTile")
    }
}
#endif
