// cursor_ios.ChatLoadingPlaceholder / Body 0x4b208c8 / getter 0x1009b6f80 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected136 {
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
        AnyView(ZStack {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ChatLoadingPlaceholder.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
}

#if DEBUG
struct BodyPreview136: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatLoadingPlaceholder")
    }
}
#endif
