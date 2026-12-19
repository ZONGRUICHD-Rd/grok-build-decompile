// cursor_ios.PlanTodoStatusMarker / Body 0x4adde5e / getter 0x100a6c614 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected178 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview178: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanTodoStatusMarker")
    }
}
#endif
