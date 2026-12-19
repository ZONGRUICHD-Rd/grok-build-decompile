// cursor_ios.RemoteControlConversationView / Body 0x4ae50ee / getter 0x1003c6b10 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected29 {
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
        c.render("RemoteControlActionFailureAlert", base: n10(c))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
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
        AnyView(n19(c).overlay { n73(c) })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).background(Color("BgChrome")))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n21(c)
            n24(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("RemoteControlNoticeStrip", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.24", true) ? n25(c) : n46(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.25", false) ? n26(c) : n33(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.26", true) ? n27(c) : n31(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("RemoteControlAuthorizationPage", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.33", false) ? n34(c) : n38(c)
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
        c.render("EmptyStateView", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.38", true) ? n39(c) : n43(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("ChatLoadingPlaceholder", slots: [])
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.46", true) ? n47(c) : n71(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(n50(c).overlay { n52(c) })
    }
    static func n50(_ c: Projection) -> AnyView {
        c.render("ChatMessageList", slots: [n51(c)])
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("Swift.a")
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.53", true) ? n54(c) : n69(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.54", true) ? n55(c) : n60(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.55", true) ? n56(c) : n58(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        c.render("RemoteControlNoticeStrip", slots: [])
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("RemoteControlNoticeStrip", slots: [])
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationView.60", true) ? n61(c) : n65(c)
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
        c.render("FeedbackView", slots: [])
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(n68(c).padding())
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("FeedbackView", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        c.render("RemoteControlNoticeStrip", slots: [])
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        c.render("RemoteControlConversationPlaceholder", slots: [])
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("ConversationLoadingOverlay", slots: [])
    }
}

#if DEBUG
struct BodyPreview29: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlConversationView")
    }
}
#endif
