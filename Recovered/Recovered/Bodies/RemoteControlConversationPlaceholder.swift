// cursor_ios.RemoteControlConversationPlaceholder / Body 0x4ae7d5a / getter 0x1003cffbc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected32 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.0", true) ? n1(c) : n14(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.1", false) ? n2(c) : n7(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.7", true) ? n8(c) : n11(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.14", false) ? n15(c) : n18(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("RemoteControlConversationPlaceholder.18", true) ? n19(c) : n22(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview32: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlConversationPlaceholder")
    }
}
#endif
