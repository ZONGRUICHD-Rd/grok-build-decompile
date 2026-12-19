// CursorUI.PaddedDivider / Body 0x4c88a8a / getter 0x101b1d694 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected582 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).frame(height: 1.0, alignment: .center))
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview582: PreviewProvider {
    static var previews: some View {
        Projection().start("PaddedDivider")
    }
}
#endif
