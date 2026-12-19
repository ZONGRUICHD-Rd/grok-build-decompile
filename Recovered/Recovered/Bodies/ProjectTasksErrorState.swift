// cursor_ios.ProjectTasksErrorState / Body 0x4b17dc0 / getter 0x100955528 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected117 {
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
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview117: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksErrorState")
    }
}
#endif
