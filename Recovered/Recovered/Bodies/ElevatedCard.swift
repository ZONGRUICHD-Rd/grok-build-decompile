// CursorUI.ElevatedCard / Body 0x4c8151a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected533 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n4(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview533: PreviewProvider {
    static var previews: some View {
        Projection().start("ElevatedCard")
    }
}
#endif
