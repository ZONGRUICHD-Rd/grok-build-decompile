// cursor_ios.RemoteControlHostAskSheet / Body 0x4bbf428 / getter 0x100dcf738 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected349 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("RemoteControlHostAskSheet.0", true) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ExecApprovalContent", slots: [])
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("McpElicitationContent", slots: [])
    }
}

#if DEBUG
struct BodyPreview349: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlHostAskSheet")
    }
}
#endif
