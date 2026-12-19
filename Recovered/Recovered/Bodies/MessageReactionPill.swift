// cursor_ios.MessageReactionPill / Body 0x4b391b0 / getter 0x100a652b0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected172 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MessageReactionPill.2", false) ? n3(c) : n11(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("MessageReactionPill.3", true) ? n4(c) : n8(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ReactionPillCapsule", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ReactionPillCapsule", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("KeyframeAnimator")
    }
}

#if DEBUG
struct BodyPreview172: PreviewProvider {
    static var previews: some View {
        Projection().start("MessageReactionPill")
    }
}
#endif
