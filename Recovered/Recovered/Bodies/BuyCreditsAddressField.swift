// cursor_ios.BuyCreditsAddressField / Body 0x4b6120e / getter 0x100b3d28c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected250 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).background { n6(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("SelectableAddressText", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview250: PreviewProvider {
    static var previews: some View {
        Projection().start("BuyCreditsAddressField")
    }
}
#endif
