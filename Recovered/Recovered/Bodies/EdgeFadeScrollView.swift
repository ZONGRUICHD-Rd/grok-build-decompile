// CursorUI.EdgeFadeScrollView / Body 0x4c81404 / getter 0x101acb738 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected532 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).fixedSize())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview532: PreviewProvider {
    static var previews: some View {
        Projection().start("EdgeFadeScrollView")
    }
}
#endif
