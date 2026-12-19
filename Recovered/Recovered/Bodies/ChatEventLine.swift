// cursor_ios.ChatEventLine / Body 0x4b20170 / getter 0x1009abc98 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected132 {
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
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview132: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatEventLine")
    }
}
#endif
