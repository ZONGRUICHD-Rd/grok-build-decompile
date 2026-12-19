// cursor_ios.PlanBuildButton / Body 0x4b3c354 / getter 0x100a751f8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected182 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Build", slots: [])
    }
}

#if DEBUG
struct BodyPreview182: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanBuildButton")
    }
}
#endif
