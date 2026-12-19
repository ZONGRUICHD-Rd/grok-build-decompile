// cursor_ios.ProjectTasksContent / Body 0x4b19b84 / getter 0x100954ed0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected114 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ProjectTasksContent.0", true) ? n1(c) : n10(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ProjectTasksContent.1", true) ? n2(c) : n7(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ProjectTasksContent.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ProjectTasksSkeleton", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ProjectTasksContent.4", true) ? n5(c) : n6(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ProjectTasksList", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ProjectTasksEmptyState", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ProjectTasksContent.7", true) ? n8(c) : n9(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("ProjectTasksEmptyState", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ProjectTasksEmptyState", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ProjectTasksErrorState", slots: [])
    }
}

#if DEBUG
struct BodyPreview114: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksContent")
    }
}
#endif
