// CursorUI.FileCardDisclosureChevron / Body 0x4c82630 / getter 0x101adac20 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected542 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).frame(width: 20.0, height: 20.0, alignment: .center))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("CursorIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview542: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardDisclosureChevron")
    }
}
#endif
