// cursor_ios.SendMessageCardRecommendedTag / Body 0x4b40718 / getter 0x100a8b088 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected193 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).fixedSize())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n6(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Recommended", "Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("SendMessageCardRecommendedTag.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview193: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardRecommendedTag")
    }
}
#endif
