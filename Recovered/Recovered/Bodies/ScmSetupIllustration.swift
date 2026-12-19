// cursor_ios.ScmSetupIllustration / Body 0x4c19a94 / getter 0x100f7b4e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected384 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n8(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).overlay { n6(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("CyclingRepoCellView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview384: PreviewProvider {
    static var previews: some View {
        Projection().start("ScmSetupIllustration")
    }
}
#endif
