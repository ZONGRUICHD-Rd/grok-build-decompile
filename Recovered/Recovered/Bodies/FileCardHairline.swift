// CursorUI.FileCardHairline / Body 0x4c438da / getter 0x101ad6a00 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected540 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).frame(height: 0.5, alignment: .center))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview540: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardHairline")
    }
}
#endif
