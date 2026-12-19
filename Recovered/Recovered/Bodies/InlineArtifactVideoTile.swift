// MarkdownRendering.InlineArtifactVideoTile / Body 0x4c6bc04 / getter 0x1018de65c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected492 {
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
        AnyView(n6(c).overlay { n8(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).overlay { n50(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Group {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.10", true) ? n11(c) : n38(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.11", true) ? n12(c) : n19(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.12", true) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n14(c), n15(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Color")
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
        c.first("InlineArtifactVideoTile.19", true) ? n20(c) : n23(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).overlay { n22(c) })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).overlay { n25(c) })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).buttonStyle(.plain))
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n28(c) }.disabled(true))
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).background { n37(c) })
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).padding())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).padding())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n33(c)
            n34(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n35(c)
            n36(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        c.candidate("Play Video", "Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.38", true) ? n39(c) : n49(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).overlay { n41(c) })
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(n42(c).padding())
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n43(c)
            n45(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("InlineArtifactVideoTile.50", true) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("ArtifactPlayBadge", slots: [])
    }
}

#if DEBUG
struct BodyPreview492: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineArtifactVideoTile")
    }
}
#endif
