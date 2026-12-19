// cursor_ios.EnvSetupActionsCard / Body 0x4b2f652 / getter 0x100a35e2c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected158 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ActionRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview158: PreviewProvider {
    static var previews: some View {
        Projection().start("EnvSetupActionsCard")
    }
}
#endif
