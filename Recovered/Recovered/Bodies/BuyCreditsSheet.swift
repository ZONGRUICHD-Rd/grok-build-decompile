// cursor_ios.BuyCreditsSheet / Body 0x4b5e334 / getter 0x100b31628 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected247 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "buyCredits.close") } })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n24(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n18(c)
            n20(c)
            n22(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).fixedSize())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.24", false) ? n25(c) : n33(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.25", true) ? n26(c) : n30(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).fixedSize())
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(Group {
            n34(c)
            n42(c)
            n57(c)
            n63(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.35", true) ? n36(c) : n39(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).fixedSize())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).fixedSize())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n43(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n44(c) })
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).overlay { n47(c) })
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.47", true) ? n48(c) : AnyView(EmptyView())
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n51(c)
        })
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(n53(c).padding())
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.57", true) ? n58(c) : AnyView(EmptyView())
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).padding())
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n63(_ c: Projection) -> AnyView {
        c.first("BuyCreditsSheet.63", true) ? n64(c) : AnyView(EmptyView())
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(Group {
            n65(c)
            n74(c)
        })
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).padding())
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(n68(c).padding())
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n69(c)
            n71(c)
            n72(c)
        })
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n71(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview247: PreviewProvider {
    static var previews: some View {
        Projection().start("BuyCreditsSheet")
    }
}
#endif
