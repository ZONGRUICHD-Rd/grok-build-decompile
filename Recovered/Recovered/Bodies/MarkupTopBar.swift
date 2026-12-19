// MarkupEditor.MarkupTopBar / Body 0x4c314b2 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected408 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
            n4(c)
            n6(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MarkupTopBar.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("TupleToolbarContent")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("MarkupTopBar.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("TupleToolbarContent")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MarkupTopBar.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("TupleToolbarContent")
    }
}

#if DEBUG
struct BodyPreview408: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkupTopBar")
    }
}
#endif
