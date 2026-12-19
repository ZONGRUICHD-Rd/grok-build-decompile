// cursor_ios.ComposerSlashCatalogLifecycleModifier / Body 0x4b74bf4 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected259 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview259: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerSlashCatalogLifecycleModifier")
    }
}
#endif
