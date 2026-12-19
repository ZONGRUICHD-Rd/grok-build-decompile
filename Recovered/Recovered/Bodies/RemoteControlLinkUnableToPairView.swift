// cursor_ios.RemoteControlLinkUnableToPairView / Body 0x4ae7fa0 / getter 0x1003beeec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected35 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview35: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlLinkUnableToPairView")
    }
}
#endif
