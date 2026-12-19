// cursor_ios.HingeSeamModifier / Body 0x4be4894 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected367 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("HingeSeamModifier.0", false) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview367: PreviewProvider {
    static var previews: some View {
        Projection().start("HingeSeamModifier")
    }
}
#endif
