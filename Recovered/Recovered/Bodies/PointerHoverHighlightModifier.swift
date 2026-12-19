// CursorUI.PointerHoverHighlightModifier / Body 0x4c84872 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected558 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n3(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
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
        c.first("PointerHoverHighlightModifier.6", true) ? n7(c) : n14(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("PointerHoverHighlightModifier.7", true) ? n8(c) : n11(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("PointerHoverHighlightModifier.8", true) ? n9(c) : n10(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("PointerHoverHighlightModifier.11", true) ? n12(c) : n13(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview558: PreviewProvider {
    static var previews: some View {
        Projection().start("PointerHoverHighlightModifier")
    }
}
#endif
