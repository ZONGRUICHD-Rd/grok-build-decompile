// CursorUI.FilterPillHeaderModifier / Body 0x4c835b6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected547 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("FilterPillHeaderModifier.0", true) ? n1(c) : n7(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).safeAreaInset(edge: .bottom) { n3(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background { n6(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding(.bottom, 8.0))
    }
    static func n5(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("FilterPillHeaderBackground", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview547: PreviewProvider {
    static var previews: some View {
        Projection().start("FilterPillHeaderModifier")
    }
}
#endif
