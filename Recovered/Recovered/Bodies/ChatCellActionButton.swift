// cursor_ios.ChatCellActionButton / Body 0x4b325a4 / getter 0x100a491e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected164 {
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
        AnyView(n4(c).overlay { n8(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(height: 36.0, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ChatCellControlButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview164: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatCellActionButton")
    }
}
#endif
