// Avatars.OverlayedAvatar / Body 0x4c65a2c / getter 0x10188f76c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected482 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n3(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("OverlayedAvatar.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n7(c)
            n9(c)
            n23(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("OverlayedAvatar.10", true) ? n11(c) : n16(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).overlay { n13(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("OverlayedAvatar.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).overlay { n20(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).background { n19(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("OverlayedAvatar.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview482: PreviewProvider {
    static var previews: some View {
        Projection().start("OverlayedAvatar")
    }
}
#endif
