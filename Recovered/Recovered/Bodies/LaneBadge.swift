// CursorUI.LaneBadge / Body 0x4ba91da / getter 0x101aff1f0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected563 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("LaneBadge.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        c.candidate("Development build", "Text")
    }
}

#if DEBUG
struct BodyPreview563: PreviewProvider {
    static var previews: some View {
        Projection().start("LaneBadge")
    }
}
#endif
