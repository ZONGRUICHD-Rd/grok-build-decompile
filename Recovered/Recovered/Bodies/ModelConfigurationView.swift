// cursor_ios.ModelConfigurationView / Body 0x4b8b3e8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected297 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n3(c)
        })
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
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n9(c)])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n10(c), n11(c)])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("ModelConfigRow")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ModelConfigurationView.11", true) ? n12(c) : n15(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ModelConfigurationView.12", true) ? n13(c) : n14(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview297: PreviewProvider {
    static var previews: some View {
        Projection().start("ModelConfigurationView")
    }
}
#endif
