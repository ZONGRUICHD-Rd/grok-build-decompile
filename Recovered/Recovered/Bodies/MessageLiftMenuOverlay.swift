// cursor_ios.MessageLiftMenuOverlay / Body 0x4b32c58 / getter 0x100a500bc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected170 {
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
        AnyView(ZStack {
            n4(c)
            n12(c)
        })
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
        AnyView(ZStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n52(c)
            n83(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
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
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n27(c)
            n38(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n28(c) })
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).buttonStyle(.plain))
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n31(c) }.disabled(true))
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).background { n37(c) })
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
        c.candidate("Dismiss reaction menu", "Text")
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).buttonStyle(.plain))
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n41(c) }.disabled(true))
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).background { n51(c) })
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(Group {
            n45(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("MessageLiftMenuOverlay.45", false) ? n46(c) : n49(c)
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
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0))) : c.render("CursorIconView", slots: [])
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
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
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n58(c)
            n74(c)
        })
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).overlay { n73(c) })
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).background { n72(c) })
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: false) {
            n65(c)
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
        AnyView(n69(c).padding())
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n73(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n74(_ c: Projection) -> AnyView {
        c.first("MessageLiftMenuOverlay.74", true) ? n75(c) : AnyView(EmptyView())
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).padding())
    }
    static func n77(_ c: Projection) -> AnyView {
        AnyView(n78(c).padding())
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n79(c)
        })
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n80(c) })
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        c.render("ReactionPillCapsule", slots: [])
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
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        AnyView(n92(c).padding())
    }
    static func n92(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n93(c)
        })
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n94(c) })
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(Group {
            n95(c)
            n99(c)
        })
    }
    static func n95(_ c: Projection) -> AnyView {
        c.first("MessageLiftMenuOverlay.95", true) ? n96(c) : AnyView(EmptyView())
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(n97(c).padding())
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(Divider())
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(n101(c).buttonStyle(.plain))
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n102(c) }.disabled(true))
    }
    static func n102(_ c: Projection) -> AnyView {
        n103(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        AnyView(n105(c).padding())
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(n106(c).padding())
    }
    static func n106(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n107(c)
            n116(c)
            n118(c)
        })
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        AnyView(Group {
            n111(c)
        })
    }
    static func n111(_ c: Projection) -> AnyView {
        c.first("MessageLiftMenuOverlay.111", true) ? n112(c) : n113(c)
    }
    static func n112(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n118(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview170: PreviewProvider {
    static var previews: some View {
        Projection().start("MessageLiftMenuOverlay")
    }
}
#endif
