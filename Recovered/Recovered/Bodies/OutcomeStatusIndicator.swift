// CursorUI.OutcomeStatusIndicator / Body 0x4c88a50 / getter 0x101b1d078 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected581 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("OutcomeStatusIndicator.0", true) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ContainedIcon", slots: [])
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ContainedIconChip", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
}

#if DEBUG
struct BodyPreview581: PreviewProvider {
    static var previews: some View {
        Projection().start("OutcomeStatusIndicator")
    }
}
#endif
