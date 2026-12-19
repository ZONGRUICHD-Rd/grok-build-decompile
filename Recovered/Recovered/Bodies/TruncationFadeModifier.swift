// cursor_ios.TruncationFadeModifier / Body 0x4b5cc7a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected241 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("TruncationFadeModifier.0", true) ? n1(c) : n13(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n5(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).fixedSize())
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.base
    }
    static func n13(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview241: PreviewProvider {
    static var previews: some View {
        Projection().start("TruncationFadeModifier")
    }
}
#endif
