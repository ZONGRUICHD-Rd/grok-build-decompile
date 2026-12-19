// CursorUI.GradientMaskModifier / Body 0x4c84548 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected552 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("GradientMaskModifier.0", true) ? n1(c) : n3(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview552: PreviewProvider {
    static var previews: some View {
        Projection().start("GradientMaskModifier")
    }
}
#endif
