// CursorUI.MenuIconDecoration / Body 0x4c878e6 / getter 0x101b14a48 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected575 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n3(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).frame(width: 32.0, height: 32.0, alignment: .center))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
}

#if DEBUG
struct BodyPreview575: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuIconDecoration")
    }
}
#endif
