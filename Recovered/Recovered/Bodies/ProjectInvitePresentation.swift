// cursor_ios.ProjectInvitePresentation / Body 0x4b12e0a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected87 {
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
        c.base
    }
}

#if DEBUG
struct BodyPreview87: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectInvitePresentation")
    }
}
#endif
