// CursorUI.ChecksProgressRing / Body 0x4c7d5d8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected518 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n2(c)
            n3(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
}

#if DEBUG
struct BodyPreview518: PreviewProvider {
    static var previews: some View {
        Projection().start("ChecksProgressRing")
    }
}
#endif
