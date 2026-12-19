// CursorUI.ContainedIconChip / Body 0x4c7dc9a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected522 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n8(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n5(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ContainedIconChip.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview522: PreviewProvider {
    static var previews: some View {
        Projection().start("ContainedIconChip")
    }
}
#endif
