// MarkupEditor.CommentMarker / Body 0x4c2f160 / getter 0x1012d32cc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected402 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n12(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).frame(width: 34.0, height: 34.0, alignment: .center))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n8(c)
            n9(c)
            n10(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview402: PreviewProvider {
    static var previews: some View {
        Projection().start("CommentMarker")
    }
}
#endif
