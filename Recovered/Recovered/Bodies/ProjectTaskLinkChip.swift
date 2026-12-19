// cursor_ios.ProjectTaskLinkChip / Body 0x4b18dd8 / getter 0x10094ab3c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected108 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).background { n11(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n8(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview108: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskLinkChip")
    }
}
#endif
