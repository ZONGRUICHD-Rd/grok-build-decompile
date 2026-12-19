// cursor_ios.QuickActionBar / Body 0x4b8fd36 / getter 0x100c90f50 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected304 {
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
        c.placeholder("GlassEffectContainer")
    }
}

#if DEBUG
struct BodyPreview304: PreviewProvider {
    static var previews: some View {
        Projection().start("QuickActionBar")
    }
}
#endif
