// cursor_ios.ChatBottomBandSurface / Body 0x4b1f286 / getter 0x1009858f8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected129 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ChatBottomBandSurface.0", false) ? n1(c) : n7(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n4(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ChatBottomBandSurface.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(height: 0.5, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ChatBottomBackdropBlur", slots: [])
    }
}

#if DEBUG
struct BodyPreview129: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatBottomBandSurface")
    }
}
#endif
