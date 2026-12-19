// cursor_ios.VoiceCallTranscript / Body 0x4bc6322 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected362 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Group {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("VoiceCallTranscript.4", false) ? n5(c) : n8(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("No speech transcribed yet", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).scrollIndicators(.hidden))
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n15(c) })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("VoiceCallTranscript.15", true) ? n16(c) : n17(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("UserMessageBubble", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
}

#if DEBUG
struct BodyPreview362: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallTranscript")
    }
}
#endif
