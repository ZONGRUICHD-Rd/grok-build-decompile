// cursor_ios.CyclingRepoCellView / Body 0x4b59630 / getter 0x100b07b2c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected226 {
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
        AnyView(n4(c).overlay { n8(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).background(Color("BgElevated")))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview226: PreviewProvider {
    static var previews: some View {
        Projection().start("CyclingRepoCellView")
    }
}
#endif
