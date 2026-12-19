// cursor_ios.UnavailableMediaTile / Body 0x4b5c380 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected231 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n4(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0)))
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview231: PreviewProvider {
    static var previews: some View {
        Projection().start("UnavailableMediaTile")
    }
}
#endif
