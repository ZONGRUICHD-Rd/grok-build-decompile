// MarkdownRendering.InlineRemoteSizedImage / Body 0x4c6c000 / getter 0x1018eed74 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected495 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.2", true) ? n3(c) : n46(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).buttonStyle(.plain))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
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
        c.first("InlineRemoteSizedImage.13", false) ? n14(c) : n17(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.17", true) ? n18(c) : n36(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.18", true) ? n19(c) : n33(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n20(c), n23(c)])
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
        AnyView(n26(c).padding())
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n27(c)
            n29(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.candidate("Contradictory frame constraints specified.", "Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).overlay { n35(c) })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(n37(c).overlay { n38(c) })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n40(c)
            n42(c)
        })
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.42", true) ? n43(c) : AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).padding())
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).padding())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).overlay { n53(c) })
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.53", false) ? n54(c) : n57(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.57", true) ? n58(c) : n76(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.58", true) ? n59(c) : n73(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n60(c), n63(c)])
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(n61(c).overlay { n62(c) })
    }
    static func n61(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n62(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).overlay { n65(c) })
    }
    static func n64(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n65(_ c: Projection) -> AnyView {
        AnyView(n66(c).padding())
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n67(c)
            n69(c)
        })
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.69", true) ? n70(c) : AnyView(EmptyView())
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(n74(c).overlay { n75(c) })
    }
    static func n74(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).overlay { n78(c) })
    }
    static func n77(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(n79(c).padding())
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n80(c)
            n82(c)
        })
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n82(_ c: Projection) -> AnyView {
        c.first("InlineRemoteSizedImage.82", true) ? n83(c) : AnyView(EmptyView())
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview495: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineRemoteSizedImage")
    }
}
#endif
