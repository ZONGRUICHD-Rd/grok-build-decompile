// cursor_ios.AgentMachineBadgeView / Body 0x4b1b398 / getter 0x100964480 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected121 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("RuntimeLocationIcon", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview121: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentMachineBadgeView")
    }
}
#endif
