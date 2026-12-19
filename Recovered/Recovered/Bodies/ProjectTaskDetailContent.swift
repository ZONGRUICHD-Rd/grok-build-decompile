// cursor_ios.ProjectTaskDetailContent / Body 0x4b17e02 / getter 0x100942b90 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected101 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n3(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Group {
            n4(c)
            n5(c)
            n13(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailHeader", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProjectTaskDetailContent.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n7(c), n8(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).textSelection(.enabled))
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Notes", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ProjectTaskDetailContent.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n15(c), n16(c)])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("ProjectTaskLinkDisplay")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailLinkRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview101: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskDetailContent")
    }
}
#endif
