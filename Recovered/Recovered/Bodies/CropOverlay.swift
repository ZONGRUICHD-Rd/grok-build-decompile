// MarkupEditor.CropOverlay / Body 0x4c2e888 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected400 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n3(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Canvas")
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview400: PreviewProvider {
    static var previews: some View {
        Projection().start("CropOverlay")
    }
}
#endif
