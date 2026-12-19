// cursor_ios.VoiceCallCardSlot / Body 0x4b7ab9c / getter 0x100bd78d4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected282 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("VoiceCallCardSlot.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("VoiceCallCardSlot.1", true) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("VoiceCallBar", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("VoiceCallBar", slots: [])
    }
}

#if DEBUG
struct BodyPreview282: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallCardSlot")
    }
}
#endif
