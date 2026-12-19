// CursorUI.HoverFadingDivider / Body 0x4c89152 / getter 0x101b28b64 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected588 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview588: PreviewProvider {
    static var previews: some View {
        Projection().start("HoverFadingDivider")
    }
}
#endif
