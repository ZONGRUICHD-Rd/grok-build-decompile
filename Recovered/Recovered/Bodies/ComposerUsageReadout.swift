// cursor_ios.ComposerUsageReadout / Body 0x4b8031e / getter 0x100be9cbc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected288 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ComposerUsageReadout.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("CursorTextButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview288: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerUsageReadout")
    }
}
#endif
