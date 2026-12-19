// cursor_ios.IntuneSettingsSection / Body 0x4ade46c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected16 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
            n11(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n7(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Microsoft Intune", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).buttonStyle(.plain))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n10(c) }.disabled(true))
    }
    static func n10(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Intune Diagnostics", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("IntuneSettingsSection.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.candidate("Work Account", "Text")
    }
}

#if DEBUG
struct BodyPreview16: PreviewProvider {
    static var previews: some View {
        Projection().start("IntuneSettingsSection")
    }
}
#endif
