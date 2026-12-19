// CursorUI.Diff / Body 0x4c8132e / getter 0x101ac9cf8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected531 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n8(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("Diff.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.candidate("No Changes", "Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Group {
            n6(c)
            n7(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("Diff.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview531: PreviewProvider {
    static var previews: some View {
        Projection().start("Diff")
    }
}
#endif
