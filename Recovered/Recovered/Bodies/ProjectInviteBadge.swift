// cursor_ios.ProjectInviteBadge / Body 0x4b12f58 / getter 0x10091b468 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected88 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.candidate("Invited", "Text")
    }
}

#if DEBUG
struct BodyPreview88: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectInviteBadge")
    }
}
#endif
