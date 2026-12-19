// cursor_ios.ServerNoticeRow / Body 0x4b25afe / getter 0x1009f10a8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected145 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).textSelection(.enabled))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n6(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview145: PreviewProvider {
    static var previews: some View {
        Projection().start("ServerNoticeRow")
    }
}
#endif
