// CursorUI.ContainedIcon / Body 0x4c7dc54 / getter 0x101ab9270 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected521 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ContainedIconChip", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview521: PreviewProvider {
    static var previews: some View {
        Projection().start("ContainedIcon")
    }
}
#endif
