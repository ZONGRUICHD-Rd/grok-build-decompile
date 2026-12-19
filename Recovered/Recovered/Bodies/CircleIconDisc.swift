// CursorUI.CircleIconDisc / Body 0x4c7dab0 / getter 0x101ab57dc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected520 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n13(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n10(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background { n8(c) })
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
        c.placeholder("AnyView")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("CircleIconDisc.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview520: PreviewProvider {
    static var previews: some View {
        Projection().start("CircleIconDisc")
    }
}
#endif
