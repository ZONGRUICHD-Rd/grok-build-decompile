// CursorUI.CardToolbar / Body 0x4c7d464 / getter 0x101ab0900 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected517 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n11(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding(.vertical, 12.0))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding(.horizontal, 12.0))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .center, spacing: 8.0) {
            n5(c)
            n8(c)
            n10(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("CardToolbar.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("CardToolbar.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).frame(height: 0.5, alignment: .center))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview517: PreviewProvider {
    static var previews: some View {
        Projection().start("CardToolbar")
    }
}
#endif
