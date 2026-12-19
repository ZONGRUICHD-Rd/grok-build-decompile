// cursor_ios.FloatingComposerContextRegistration / Body 0x4b83972 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected291 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).background { n5(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("FloatingComposerContextRegistration.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ScreenSideInsetReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview291: PreviewProvider {
    static var previews: some View {
        Projection().start("FloatingComposerContextRegistration")
    }
}
#endif
