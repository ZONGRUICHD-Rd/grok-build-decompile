// cursor_ios.ComposerStack / Body 0x4b7aa1a / getter 0x100bd657c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected281 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n6(c)
            n12(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("ComposerStack.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ComposerStack.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).fixedSize())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("VoiceCallCardSlot", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ComposerStack.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview281: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerStack")
    }
}
#endif
