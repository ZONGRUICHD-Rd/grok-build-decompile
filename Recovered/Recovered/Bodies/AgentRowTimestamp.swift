// cursor_ios.AgentRowTimestamp / Body 0x4afd428 / getter 0x1008b0414 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected62 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).fixedSize())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview62: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentRowTimestamp")
    }
}
#endif
