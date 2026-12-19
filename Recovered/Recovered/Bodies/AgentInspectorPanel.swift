// cursor_ios.AgentInspectorPanel / Body 0x4afec28 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected54 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
            n3(c)
            n12(c)
            n14(c)
            n17(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("AgentInspectorHeader", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n4(c), n5(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("AgentInspectorInfoRow")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("AgentInspectorPanel.5", true) ? n6(c) : n9(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CopyableMetadataValueModifier", base: n7(c))
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("CopyableMetadataValueModifier", base: n10(c))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("AgentInspectorPanel.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("ProjectPeopleSection", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n15(c), n16(c)])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("PullRequestReviewItem")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("AgentInspectorPullRequestRow", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("AgentInspectorPanel.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n19(c), n20(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("AgentInspectorDemosGrid", slots: [])
    }
}

#if DEBUG
struct BodyPreview54: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentInspectorPanel")
    }
}
#endif
