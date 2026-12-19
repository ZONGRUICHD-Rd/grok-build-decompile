// cursor_ios.ChipScrollRowModifier / Body 0x4b56a26 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected220 {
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
        AnyView(n4(c).scrollIndicators(.hidden))
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview220: PreviewProvider {
    static var previews: some View {
        Projection().start("ChipScrollRowModifier")
    }
}
#endif
