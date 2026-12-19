// CursorUI.WorkingDotsView / Body 0x4c89db8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected599 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("WorkingDotsView.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("WorkingDotsRepresentable", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n6(c)
            n10(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n7(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview599: PreviewProvider {
    static var previews: some View {
        Projection().start("WorkingDotsView")
    }
}
#endif
