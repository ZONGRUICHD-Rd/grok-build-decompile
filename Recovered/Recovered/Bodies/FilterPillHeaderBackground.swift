// CursorUI.FilterPillHeaderBackground / Body 0x4c83fac / getter 0x101ae3908 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected548 {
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
        AnyView(n4(c).overlay { n5(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).frame(height: 12.0, alignment: .center))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
}

#if DEBUG
struct BodyPreview548: PreviewProvider {
    static var previews: some View {
        Projection().start("FilterPillHeaderBackground")
    }
}
#endif
