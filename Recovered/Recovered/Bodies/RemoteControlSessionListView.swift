// cursor_ios.RemoteControlSessionListView / Body 0x4ae7da0 / getter 0x1003bf19c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected33 {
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
        c.render("FloatingComposerContextRegistration", base: n4(c))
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
        AnyView(n8(c).scrollIndicators(.hidden))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).background(Color("BgChrome")))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).listStyle(.plain))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(List {
            n15(c)
            n21(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.15", true) ? n16(c) : AnyView(EmptyView())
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
        c.render("RemoteControlNoticeStrip", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.21", false) ? n22(c) : n50(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.22", false) ? n23(c) : n37(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.23", false) ? n24(c) : n30(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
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
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).padding())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.37", true) ? n38(c) : n43(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("RemoteControlAuthorizationPage", slots: [])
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
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).padding())
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.50", false) ? n51(c) : n66(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.51", true) ? n52(c) : n59(c)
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
        AnyView(n57(c).padding())
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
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
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).padding())
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n66(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionListView.66", false) ? n67(c) : n74(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).padding())
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n75(c) })
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("AgentListRowHighlightModifier", base: n76(c))
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n81(c) }.disabled(true))
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("RemoteControlSessionRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview33: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlSessionListView")
    }
}
#endif
