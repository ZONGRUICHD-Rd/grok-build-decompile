// cursor_ios.InboxWorkspaceFooterRowView / Body 0x4b0ccf4 / getter 0x100f146a0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected376 {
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
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview376: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxWorkspaceFooterRowView")
    }
}
#endif
