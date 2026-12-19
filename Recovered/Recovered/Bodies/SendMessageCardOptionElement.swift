// cursor_ios.SendMessageCardOptionElement / Body 0x4b406e8 / getter 0x100a8a7d4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected192 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("SendMessageCardOptionElement.0", true) ? n1(c) : n5(c)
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
        c.slot(0)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview192: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardOptionElement")
    }
}
#endif
