// cursor_ios.NavigationBarFade / Body 0x4b5c358 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected230 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).background { n2(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.base
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("NavigationBarAlpha", slots: [])
    }
}

#if DEBUG
struct BodyPreview230: PreviewProvider {
    static var previews: some View {
        Projection().start("NavigationBarFade")
    }
}
#endif
