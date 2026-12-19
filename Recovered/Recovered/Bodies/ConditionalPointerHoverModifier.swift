// CursorUI.ConditionalPointerHoverModifier / Body 0x4c84dde / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected561 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ConditionalPointerHoverModifier.0", true) ? n1(c) : n3(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("PointerHoverHighlightModifier", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview561: PreviewProvider {
    static var previews: some View {
        Projection().start("ConditionalPointerHoverModifier")
    }
}
#endif
