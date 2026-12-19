// cursor_ios.MessageReactionsRow / Body 0x4b390be / getter 0x100a62d64 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected171 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MessageReactionsRow.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MessageReactionPill", slots: [])
    }
}

#if DEBUG
struct BodyPreview171: PreviewProvider {
    static var previews: some View {
        Projection().start("MessageReactionsRow")
    }
}
#endif
