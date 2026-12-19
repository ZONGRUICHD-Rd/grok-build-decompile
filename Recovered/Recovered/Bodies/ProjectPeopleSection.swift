// cursor_ios.ProjectPeopleSection / Body 0x4b171fa / getter 0x100938e84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected95 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n1(c), n2(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Row")
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ProjectPeopleSection.2", true) ? n3(c) : n9(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("ProjectPeopleSection.3", true) ? n4(c) : n8(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ProjectPeopleActionRow", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("ProjectPersonRow", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).buttonStyle(.plain))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n12(c) }.disabled(true))
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ProjectPeopleActionRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview95: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectPeopleSection")
    }
}
#endif
