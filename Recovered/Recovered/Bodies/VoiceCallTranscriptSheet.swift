// cursor_ios.VoiceCallTranscriptSheet / Body 0x4bc2ff0 / getter 0x100de8b64 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected357 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("VoiceCallTranscriptSheet.1", false) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "voiceCall.sheet.close") } })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n12(c)
            n15(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("VoiceCallTranscriptSheet.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("VoiceCallBar", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("VoiceCallSheetTranscript", slots: [])
    }
}

#if DEBUG
struct BodyPreview357: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallTranscriptSheet")
    }
}
#endif
