// cursor_ios.AuthenticationView / Body 0x4ad976e / getter 0x1001bc0e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected8 {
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
        AnyView(n6(c).background { n88(c) })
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
        AnyView(Group {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("AuthenticationView.10", true) ? n11(c) : n51(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n18(c)
            n30(c)
            n31(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n26(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Image(decorative: "CUBE_2D"))
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).fixedSize())
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n28(c)
            n29(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        c.candidate("Couldn't verify this device", "Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        c.candidate("Couldn't set up this device", "Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).padding())
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n35(c)
            n40(c)
            n43(c)
            n45(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("AuthenticationView.35", true) ? n36(c) : AnyView(EmptyView())
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).padding())
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        c.candidate("Contradictory frame constraints specified.", "Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("AuthenticationView.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("IntuneSignInDetails", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).fixedSize())
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.candidate("OK", "Text")
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(n52(c).safeAreaInset(edge: .bottom) { n68(c) })
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n54(c)
            n55(c)
            n67(c)
        })
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(n57(c).padding())
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n59(c)
            n63(c)
        })
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(Image(decorative: "CUBE_2D"))
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).fixedSize())
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n65(c)
            n66(c)
        })
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n66(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(n71(c).padding())
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n72(c)
            n77(c)
            n80(c)
            n82(c)
        })
    }
    static func n72(_ c: Projection) -> AnyView {
        c.first("AuthenticationView.72", true) ? n73(c) : AnyView(EmptyView())
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(n75(c).padding())
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("AuthenticationView.80", true) ? n81(c) : AnyView(EmptyView())
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("IntuneSignInDetails", slots: [])
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(n85(c).fixedSize())
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("LivingDotsBackground", slots: [])
    }
}

#if DEBUG
struct BodyPreview8: PreviewProvider {
    static var previews: some View {
        Projection().start("AuthenticationView")
    }
}
#endif
