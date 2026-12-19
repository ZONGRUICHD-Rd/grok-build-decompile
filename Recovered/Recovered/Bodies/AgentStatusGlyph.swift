// cursor_ios.AgentStatusGlyph / Body 0x4b02e2c / getter 0x1008b8fa0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected66 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("AgentStatusGlyph.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("AgentStatusGlyph.1", true) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ChecksProgressRing", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview66: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentStatusGlyph")
    }
}
#endif
