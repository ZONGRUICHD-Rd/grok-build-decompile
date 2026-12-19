// CursorUI.SkeletonBar / Body 0x4c89a16 / getter 0x101b2f494 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected596 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n4(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("SkeletonBar.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview596: PreviewProvider {
    static var previews: some View {
        Projection().start("SkeletonBar")
    }
}
#endif
