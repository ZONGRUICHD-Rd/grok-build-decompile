// CursorUI.EmptyStateView / Body 0x4c81620 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected534 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n4(c)
            n7(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("EmptyStateView.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("EmptyStateView.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("EmptyStateView.9", true) ? n10(c) : n12(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview534: PreviewProvider {
    static var previews: some View {
        Projection().start("EmptyStateView")
    }
}
#endif
