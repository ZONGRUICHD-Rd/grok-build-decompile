// cursor_ios.RuntimeStateSection / Body 0x4b9b794 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected310 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n1(c), n2(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Row")
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview310: PreviewProvider {
    static var previews: some View {
        Projection().start("RuntimeStateSection")
    }
}
#endif
