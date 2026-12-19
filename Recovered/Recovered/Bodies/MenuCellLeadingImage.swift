// CursorUI.MenuCellLeadingImage / Body 0x4c8791c / getter 0x101b0e34c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected576 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MenuCellLeadingImage.2", true) ? n3(c) : n9(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview576: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellLeadingImage")
    }
}
#endif
