// cursor_ios.SendMessageCardMarker / Body 0x4b40934 / getter 0x100a8b748 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected195 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n4(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview195: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardMarker")
    }
}
#endif
