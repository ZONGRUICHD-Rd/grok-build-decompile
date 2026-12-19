// cursor_ios.BlurFadeTransition / Body 0x4b78710 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected272 {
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
        c.render("BlurFadeTransition", slots: [])
    }
}

#if DEBUG
struct BodyPreview272: PreviewProvider {
    static var previews: some View {
        Projection().start("BlurFadeTransition")
    }
}
#endif
