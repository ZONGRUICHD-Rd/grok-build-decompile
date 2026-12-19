// cursor_ios.ProjectPersonRow / Body 0x4b17248 / getter 0x10093a244 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected96 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview96: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectPersonRow")
    }
}
#endif
