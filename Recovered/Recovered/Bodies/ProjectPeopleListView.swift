// cursor_ios.ProjectPeopleListView / Body 0x4b16fc2 / getter 0x100933b3c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected94 {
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n8(c), n9(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("ProjectPerson")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ProjectPersonRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview94: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectPeopleListView")
    }
}
#endif
