// cursor_ios.QuickActionBubble / Body 0x4b4c036 / getter 0x100ad15ec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected204 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n14(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).background { n11(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).fixedSize())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Quick action ", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).overlay { n13(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview204: PreviewProvider {
    static var previews: some View {
        Projection().start("QuickActionBubble")
    }
}
#endif
