// CursorUI.MenuCellPointerHoverModifier / Body 0x4c8677e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected574 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MenuCellPointerHoverModifier.0", true) ? n1(c) : n4(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("PointerHoverHighlightModifier", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview574: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellPointerHoverModifier")
    }
}
#endif
