// cursor_ios.ConversationTerminalErrorView / Body 0x4b2eed0 / getter 0x100a33474 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected157 {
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
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n8(c)
            n16(c)
            n19(c)
            n24(c)
            n26(c)
            n30(c)
            n34(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Group {
            n13(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.13", true) ? n14(c) : n15(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("BuyCreditsOnWebNotice", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.26", true) ? n27(c) : AnyView(EmptyView())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).padding())
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.30", true) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("ConversationTerminalErrorView.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(n37(c).padding())
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview157: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationTerminalErrorView")
    }
}
#endif
