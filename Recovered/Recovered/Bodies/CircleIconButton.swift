// CursorUI.CircleIconButton / Body 0x4c7da70 / getter 0x101ab5258 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected519 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("CircleIconButton.0", true) ? n1(c) : n6(c)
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
        AnyView(Button(action: {}) { n5(c) }.disabled(true))
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("CircleIconDisc", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("CircleIconDisc", slots: [])
    }
}

#if DEBUG
struct BodyPreview519: PreviewProvider {
    static var previews: some View {
        Projection().start("CircleIconButton")
    }
}
#endif
