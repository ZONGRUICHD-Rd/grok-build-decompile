// CursorUI.InheritedPointerHoverModifier / Body 0x4c84d68 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected560 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ConditionalPointerHoverModifier", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview560: PreviewProvider {
    static var previews: some View {
        Projection().start("InheritedPointerHoverModifier")
    }
}
#endif
