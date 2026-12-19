// cursor_ios.ToolDetailView / Body 0x4b481b6 / getter 0x100ab89cc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected201 {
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.6", false) ? n7(c) : n8(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "conversation.workedDetail.close") } })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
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
        AnyView(n21(c).background(Color("BgElevated")))
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n22(c)
        })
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
        c.first("ToolDetailView.26", true) ? n27(c) : n75(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n28(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.28", true) ? n29(c) : n64(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).padding())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n32(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.32", true) ? n33(c) : n63(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.33", false) ? n34(c) : n44(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.34", true) ? n35(c) : n38(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Group {
            n36(c)
            n37(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(Group {
            n39(c)
            n41(c)
        })
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(n42(c).padding())
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.44", true) ? n45(c) : n60(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(Group {
            n46(c)
            n48(c)
            n51(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).padding())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.51", true) ? n52(c) : AnyView(EmptyView())
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(n53(c).padding())
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).buttonStyle(.bordered))
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n56(c) }.disabled(true))
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(Label { n58(c) } icon: { n59(c) })
    }
    static func n58(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(Group {
            n61(c)
            n62(c)
        })
    }
    static func n61(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n62(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n63(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n65(c) })
    }
    static func n65(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.65", false) ? n66(c) : n69(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).padding())
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.69", true) ? n70(c) : n74(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).buttonStyle(.plain))
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n73(c) }.disabled(true))
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
    static func n74(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(LazyVStack(spacing: 0.0) {
            n76(c)
        })
    }
    static func n76(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.76", true) ? n77(c) : n112(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        AnyView(n78(c).padding())
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n80(c)
        })
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.80", true) ? n81(c) : n111(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.81", false) ? n82(c) : n92(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.82", true) ? n83(c) : n86(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(Group {
            n84(c)
            n85(c)
        })
    }
    static func n84(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n85(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(Group {
            n87(c)
            n89(c)
        })
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(n90(c).padding())
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n92(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.92", true) ? n93(c) : n108(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(Group {
            n94(c)
            n96(c)
            n99(c)
        })
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(n97(c).padding())
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n99(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.99", true) ? n100(c) : AnyView(EmptyView())
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(n101(c).padding())
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(n103(c).buttonStyle(.bordered))
    }
    static func n103(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n104(c) }.disabled(true))
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(Label { n106(c) } icon: { n107(c) })
    }
    static func n106(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n107(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n108(_ c: Projection) -> AnyView {
        AnyView(Group {
            n109(c)
            n110(c)
        })
    }
    static func n109(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n110(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n111(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n113(c) })
    }
    static func n113(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.113", false) ? n114(c) : n117(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        AnyView(n115(c).padding())
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n117(_ c: Projection) -> AnyView {
        c.first("ToolDetailView.117", true) ? n118(c) : n122(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        AnyView(n120(c).buttonStyle(.plain))
    }
    static func n120(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n121(c) }.disabled(true))
    }
    static func n121(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
    static func n122(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview201: PreviewProvider {
    static var previews: some View {
        Projection().start("ToolDetailView")
    }
}
#endif
