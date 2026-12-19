// cursor_ios.EnabledAppRootView / Body 0x4ad61b8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected4 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ForceUpdateRootModifier", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("AuthenticatedRootView", slots: [])
    }
}

#if DEBUG
struct BodyPreview4: PreviewProvider {
    static var previews: some View {
        Projection().start("EnabledAppRootView")
    }
}
#endif
