// cursor_ios.ProjectTasksSheet / Body 0x4b1986a / getter 0x10095375c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected113 {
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
        c.first("ProjectTasksSheet.4", false) ? n5(c) : n6(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ProjectTasksContent", slots: [])
    }
}

#if DEBUG
struct BodyPreview113: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksSheet")
    }
}
#endif
