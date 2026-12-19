// cursor_ios.ReadOnlyScrollToLatestDock / Body 0x4b27a86 / getter 0x100a13f60 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected151 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).background { n16(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).frame(height: 44.0, alignment: .center))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n13(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ReadOnlyScrollToLatestDock.6", false) ? n7(c) : n12(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("QuickActionBar", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ReadOnlyScrollToLatestDock.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("ChatScrollToLatestButton", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("WindowReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview151: PreviewProvider {
    static var previews: some View {
        Projection().start("ReadOnlyScrollToLatestDock")
    }
}
#endif
