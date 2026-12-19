// MarkdownRendering.AdaptiveInlineMediaFrame / Body 0x4c6abfe / getter 0x1018d7d8c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected489 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("AdaptiveInlineMediaFrame.1", true) ? n2(c) : n14(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AdaptiveInlineMediaFrame.2", true) ? n3(c) : n8(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n7(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n13(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).overlay { n18(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview489: PreviewProvider {
    static var previews: some View {
        Projection().start("AdaptiveInlineMediaFrame")
    }
}
#endif
