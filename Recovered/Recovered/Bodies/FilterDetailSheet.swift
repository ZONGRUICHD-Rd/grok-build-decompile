// cursor_ios.FilterDetailSheet / Body 0x4b09808 / getter 0x1008f2620 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected81 {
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
            n7(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n5(c), n6(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n6(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Show All", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n8(c), n10(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview81: PreviewProvider {
    static var previews: some View {
        Projection().start("FilterDetailSheet")
    }
}
#endif
