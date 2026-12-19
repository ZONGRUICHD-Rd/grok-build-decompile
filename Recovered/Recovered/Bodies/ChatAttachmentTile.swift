// cursor_ios.ChatAttachmentTile / Body 0x4b4e2f4 / getter 0x100acdac0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected206 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ChatAttachmentTile.0", true) ? n1(c) : n6(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ChatAttachmentTile.1", true) ? n2(c) : n4(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ChatImageActionsModifier", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
}

#if DEBUG
struct BodyPreview206: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatAttachmentTile")
    }
}
#endif
