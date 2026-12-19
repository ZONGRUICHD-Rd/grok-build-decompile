// CursorUI.LandscapeRotationGateModifier / Body 0x4c84e86 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected562 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview562: PreviewProvider {
    static var previews: some View {
        Projection().start("LandscapeRotationGateModifier")
    }
}
#endif
