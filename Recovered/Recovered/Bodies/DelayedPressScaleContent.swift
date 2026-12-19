// CursorUI.DelayedPressScaleContent / Body 0x4c84814 / getter 0x101af6488 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected556 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("InheritedPointerHoverModifier", base: n2(c))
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
        c.placeholder("Opaque")
    }
}

#if DEBUG
struct BodyPreview556: PreviewProvider {
    static var previews: some View {
        Projection().start("DelayedPressScaleContent")
    }
}
#endif
