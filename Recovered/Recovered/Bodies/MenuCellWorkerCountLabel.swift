// CursorUI.MenuCellWorkerCountLabel / Body 0x4c879d6 / getter 0x101b1439c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected578 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MenuCellWorkerCountLabel.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).frame(width: 6.0, height: 6.0, alignment: .center))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview578: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellWorkerCountLabel")
    }
}
#endif
