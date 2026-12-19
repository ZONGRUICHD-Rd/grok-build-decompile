// cursor_ios.AgentVoiceCallChip / Body 0x4b0708a / getter 0x1008c9b4c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected72 {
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
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).fixedSize())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("AgentVoiceCallChip.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Voice chat in progress", "Text")
    }
}

#if DEBUG
struct BodyPreview72: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentVoiceCallChip")
    }
}
#endif
