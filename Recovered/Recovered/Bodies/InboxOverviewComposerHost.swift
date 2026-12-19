// cursor_ios.InboxOverviewComposerHost / Body 0x4befe50 / getter 0x100eb791c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected370 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("InboxOverviewComposerHost.0", true) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("FloatingComposerModifier", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview370: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxOverviewComposerHost")
    }
}
#endif
