// cursor_ios.SendMessageCardImageTile / Body 0x4b3d5e8 / getter 0x100a7f540 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected189 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n60(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n59(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n18(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).overlay { n15(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n13(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SendMessageCardImage", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ChatCellTapArea", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n20(c)
            n21(c)
            n54(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("SendMessageCardMarker", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n24(c)
            n39(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n25(c)
            n33(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n26(c)
            n29(c)
        })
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
        c.first("SendMessageCardImageTile.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRecommendedTag", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.33", true) ? n34(c) : AnyView(EmptyView())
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
        c.placeholder("Text")
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n40(c)
            n44(c)
            n50(c)
        })
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).fixedSize())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.44", true) ? n45(c) : AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.50", true) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRecommendedTag", slots: [])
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
        AnyView(n58(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.60", true) ? n61(c) : AnyView(EmptyView())
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImageTile.61", true) ? n62(c) : AnyView(EmptyView())
    }
    static func n62(_ c: Projection) -> AnyView {
        c.render("ChatCellTapArea", slots: [])
    }
}

#if DEBUG
struct BodyPreview189: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardImageTile")
    }
}
#endif
