// cursor_ios.ReceivedProjectInviteSheet / Body 0x4b12ffc / getter 0x10091b864 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected90 {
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
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n22(c)
            n28(c)
            n32(c)
            n33(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n12(c)
            n16(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).frame(width: 64.0, height: 64.0, alignment: .center))
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ReceivedProjectInviteSheet.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).background { n20(c) })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n23(c)
            n26(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.candidate("Accept Invite", "Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("ReceivedProjectInviteSheet.26", true) ? n27(c) : AnyView(EmptyView())
    }
    static func n27(_ c: Projection) -> AnyView {
        c.candidate("Decline", "Text")
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("ReceivedProjectInviteSheet.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n34(c)
            n36(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Accept Invite", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Decline", slots: []) : c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview90: PreviewProvider {
    static var previews: some View {
        Projection().start("ReceivedProjectInviteSheet")
    }
}
#endif
