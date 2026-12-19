// CursorUI.CursorToolbarItem / Body 0x4c80ef0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected528 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("HoverEffectHost", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Label { n10(c) } icon: { n11(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
}

#if DEBUG
struct BodyPreview528: PreviewProvider {
    static var previews: some View {
        Projection().start("CursorToolbarItem")
    }
}
#endif
