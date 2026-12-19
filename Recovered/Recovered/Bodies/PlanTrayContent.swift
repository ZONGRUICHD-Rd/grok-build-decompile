// cursor_ios.PlanTrayContent / Body 0x4b3c758 / getter 0x100a787a4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected184 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("CommunicationHeader", slots: [n4(c), n5(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.candidate("Build", "Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("PlanTrayContent.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Build", slots: [])
    }
}

#if DEBUG
struct BodyPreview184: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanTrayContent")
    }
}
#endif
