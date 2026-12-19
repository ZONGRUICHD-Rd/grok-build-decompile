// cursor_ios.InboxOverviewDestinationView / Body 0x4be49f0 / getter 0x100eb5be4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected368 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("InboxOverviewDestinationView.0", true) ? n1(c) : n15(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("InboxOverviewDestinationView.1", true) ? n2(c) : n6(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("InboxOverviewDestinationView.2", true) ? n3(c) : n5(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("InboxOverviewComposerHost", slots: [n4(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("InboxOverviewAgentList", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("AgentDetailView", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("InboxOverviewDestinationView.6", true) ? n7(c) : n13(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("InboxOverviewComposerHost", slots: [n8(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).background(Color("BgChrome")))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("RemoteControlSessionListView", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("InboxOverviewComposerHost", slots: [n14(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("RemoteControlConversationView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("RemoteControlDestinationView", slots: [])
    }
}

#if DEBUG
struct BodyPreview368: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxOverviewDestinationView")
    }
}
#endif
