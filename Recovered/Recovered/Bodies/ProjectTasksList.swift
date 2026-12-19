// cursor_ios.ProjectTasksList / Body 0x4b190e6 / getter 0x10094e8e4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected109 {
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
        c.render("MenuSections", slots: [n4(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Group {
            n5(c)
            n7(c)
            n9(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProjectTasksList.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ProjectTasksRefreshBanner", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n8(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("ProjectTaskSectionView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("ProjectTasksList.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ProjectTasksDoneGroup", slots: [])
    }
}

#if DEBUG
struct BodyPreview109: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksList")
    }
}
#endif
