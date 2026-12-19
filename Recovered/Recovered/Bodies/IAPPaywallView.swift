// Billing.IAPPaywallView / Body 0x4c2072c / getter 0x10106f628 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected391 {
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
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n11(c)
        })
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
        c.first("IAPPaywallView.14", false) ? n15(c) : n25(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.15", false) ? n16(c) : n17(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("PurchaseSuccessView", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n21(c)
            n23(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.candidate("Purchase Failed", "Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Close", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.25", false) ? n26(c) : n37(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.26", false) ? n27(c) : n30(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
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
        AnyView(n32(c).padding())
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n35(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.candidate("Restore Purchases", "Text")
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Try Again", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n39(c)
            n53(c)
        })
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).scrollIndicators(.hidden))
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: true) {
            n47(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n49(c)
        })
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n50(c) })
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("PlanCard", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n55(c)
            n60(c)
            n87(c)
        })
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n57(c)
        })
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n58(c) })
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n61(c)
            n72(c)
            n79(c)
        })
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.61", true) ? n62(c) : n70(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.62", true) ? n63(c) : n67(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Current Plan", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.72", true) ? n73(c) : AnyView(EmptyView())
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n75(c) }.disabled(true))
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).fixedSize())
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        c.candidate("OK", "Text")
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(n84(c).fixedSize())
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        c.placeholder("Text")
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
        AnyView(HStack {
            n91(c)
            n97(c)
        })
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n94(c) }.disabled(true))
    }
    static func n94(_ c: Projection) -> AnyView {
        c.first("IAPPaywallView.94", true) ? n95(c) : n96(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n96(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n99(c) }.disabled(true))
    }
    static func n99(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview391: PreviewProvider {
    static var previews: some View {
        Projection().start("IAPPaywallView")
    }
}
#endif
