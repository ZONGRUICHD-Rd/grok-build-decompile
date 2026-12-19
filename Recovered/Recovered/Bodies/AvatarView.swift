// Avatars.AvatarView / Body 0x4c65462 / getter 0x1018875d0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected479 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n16(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n4(c)
            n6(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("AvatarView.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("AvatarView.9", false) ? n10(c) : n13(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).overlay { n15(c) })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview479: PreviewProvider {
    static var previews: some View {
        Projection().start("AvatarView")
    }
}
#endif
