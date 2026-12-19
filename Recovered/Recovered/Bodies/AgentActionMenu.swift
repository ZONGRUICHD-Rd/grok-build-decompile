// cursor_ios.AgentActionMenu / Body 0x4af68f2 / getter 0x100816fd0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected47 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n44(c)
            n59(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Section {
            n2(c)
            n8(c)
            n14(c)
            n20(c)
            n26(c)
            n32(c)
            n38(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n5(c) }.disabled(true))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Label { n6(c) } icon: { n7(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.candidate("View Details", "Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n11(c) }.disabled(true))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Label { n12(c) } icon: { n13(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Send", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n17(c) }.disabled(true))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Label { n18(c) } icon: { n19(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Edit", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n23(c) }.disabled(true))
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Label { n24(c) } icon: { n25(c) })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.candidate("Rename", "Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.26", true) ? n27(c) : AnyView(EmptyView())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n29(c) }.disabled(true))
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(Label { n30(c) } icon: { n31(c) })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.candidate("Unpin", "Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n35(c) }.disabled(true))
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Label { n36(c) } icon: { n37(c) })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.candidate("Pin", "Text")
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.38", true) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n41(c) }.disabled(true))
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(Label { n42(c) } icon: { n43(c) })
    }
    static func n42(_ c: Projection) -> AnyView {
        c.candidate("Fork Chat", "Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.44", true) ? n45(c) : AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(Section {
            n46(c)
            n57(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(Menu { n51(c)
            n54(c) } label: { n48(c) })
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(Label { n49(c) } icon: { n50(c) })
    }
    static func n49(_ c: Projection) -> AnyView {
        c.candidate("Mark Read", "Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n53(c) }.disabled(true))
    }
    static func n53(_ c: Projection) -> AnyView {
        c.candidate("Mark Unrd", "Text")
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n56(c) }.disabled(true))
    }
    static func n56(_ c: Projection) -> AnyView {
        c.candidate("Mark Unread", "Text")
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.placeholder("ShareLink")
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Section {
            n60(c)
            n72(c)
        })
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.60", true) ? n61(c) : AnyView(EmptyView())
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.61", true) ? n62(c) : n67(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n64(c) }.disabled(true))
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(Label { n65(c) } icon: { n66(c) })
    }
    static func n65(_ c: Projection) -> AnyView {
        c.candidate("AppIcon-Light-iOS-Default-1024x1024", "Text")
    }
    static func n66(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n69(c) }.disabled(true))
    }
    static func n69(_ c: Projection) -> AnyView {
        AnyView(Label { n70(c) } icon: { n71(c) })
    }
    static func n70(_ c: Projection) -> AnyView {
        c.candidate("Copy Link", "Text")
    }
    static func n71(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n72(_ c: Projection) -> AnyView {
        c.first("AgentActionMenu.72", true) ? n73(c) : AnyView(EmptyView())
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n75(c) }.disabled(true))
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(Label { n76(c) } icon: { n77(c) })
    }
    static func n76(_ c: Projection) -> AnyView {
        c.candidate("Copy ID", "Text")
    }
    static func n77(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview47: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentActionMenu")
    }
}
#endif
