// cursor_ios.MessageReactionLiftHost / Body 0x4b32854 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected167 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).background { n7(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.base
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("MessageReactionLiftHost.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).frame(width: 1.0, height: 1.0, alignment: .center))
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ReactionEmojiKeyboardField", slots: [])
    }
}

#if DEBUG
struct BodyPreview167: PreviewProvider {
    static var previews: some View {
        Projection().start("MessageReactionLiftHost")
    }
}
#endif
