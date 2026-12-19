// CursorUI.MenuCellLabelRow / Body 0x4c87976 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected577 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n1(c)
            n2(c)
            n5(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        (c.library?.name ?? c.title).map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("AnyView")
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MenuCellLabelRow.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MenuCellLabelRow.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview577: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellLabelRow")
    }
}
#endif
