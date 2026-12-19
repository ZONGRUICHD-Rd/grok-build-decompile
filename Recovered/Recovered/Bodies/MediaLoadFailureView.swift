// cursor_ios.MediaLoadFailureView / Body 0x4b5c6ca / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected234 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n4(c)
            n5(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0)))
    }
    static func n4(_ c: Projection) -> AnyView {
        c.candidate("Couldn't load image", "Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Try Again", "Text")
    }
}

#if DEBUG
struct BodyPreview234: PreviewProvider {
    static var previews: some View {
        Projection().start("MediaLoadFailureView")
    }
}
#endif
