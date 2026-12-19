// cursor_ios.ProjectTaskOwnerAvatar / Body 0x4b16800 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected107 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
}

#if DEBUG
struct BodyPreview107: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskOwnerAvatar")
    }
}
#endif
