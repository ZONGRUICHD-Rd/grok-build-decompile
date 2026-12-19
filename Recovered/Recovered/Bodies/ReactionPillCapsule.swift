// cursor_ios.ReactionPillCapsule / Body 0x4b3b0aa / getter 0x100a634f8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected173 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).background { n12(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n11(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background { n10(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n8(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ReactionPillCapsule.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview173: PreviewProvider {
    static var previews: some View {
        Projection().start("ReactionPillCapsule")
    }
}
#endif
