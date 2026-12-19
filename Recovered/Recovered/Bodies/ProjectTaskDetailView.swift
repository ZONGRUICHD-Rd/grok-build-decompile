// cursor_ios.ProjectTaskDetailView / Body 0x4b17d1e / getter 0x10094260c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected100 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ProjectTaskDetailView.0", true) ? n1(c) : n4(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailContent", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview100: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskDetailView")
    }
}
#endif
