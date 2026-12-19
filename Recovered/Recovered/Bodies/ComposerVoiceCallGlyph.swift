// cursor_ios.ComposerVoiceCallGlyph / Body 0x4b7ac8e / getter 0x100be1fa4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected283 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n10(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n7(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background(Color("BgNeutral")))
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).foregroundStyle(Color("IconInverted")))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0)))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ComposerVoiceCallGlyph.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ComposerVoiceCallGlyph.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview283: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerVoiceCallGlyph")
    }
}
#endif
