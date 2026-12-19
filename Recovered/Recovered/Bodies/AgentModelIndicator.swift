// cursor_ios.AgentModelIndicator / Body 0x4b74ba2 / getter 0x100b75d28 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected258 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(height: 36.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.candidate("This agent runs on ", "Text")
    }
}

#if DEBUG
struct BodyPreview258: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentModelIndicator")
    }
}
#endif
