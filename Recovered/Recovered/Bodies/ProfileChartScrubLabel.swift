// cursor_ios.ProfileChartScrubLabel / Body 0x4bac4ee / getter 0x100d748c4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected332 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).fixedSize())
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n8(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background { n7(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview332: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileChartScrubLabel")
    }
}
#endif
