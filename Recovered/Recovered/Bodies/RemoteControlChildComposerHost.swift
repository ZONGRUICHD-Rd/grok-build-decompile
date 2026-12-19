// cursor_ios.RemoteControlChildComposerHost / Body 0x4ae80f2 / getter 0x1003d252c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected38 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("FloatingComposerModifier", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview38: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlChildComposerHost")
    }
}
#endif
