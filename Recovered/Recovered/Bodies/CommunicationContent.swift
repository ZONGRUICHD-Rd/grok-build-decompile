// cursor_ios.CommunicationContent / Body 0x4b6191e / getter 0x100b3b46c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected253 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n21(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n11(c)
            n15(c)
            n17(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CommunicationHeader", slots: [n12(c), n13(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("CommunicationDismissButton", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("RetryCountdownLabel", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("BuyCreditsOnWebNotice", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n25(c)
            n28(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("CommunicationContent.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview253: PreviewProvider {
    static var previews: some View {
        Projection().start("CommunicationContent")
    }
}
#endif
