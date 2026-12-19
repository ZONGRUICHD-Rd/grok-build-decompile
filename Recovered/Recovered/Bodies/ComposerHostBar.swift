// cursor_ios.ComposerHostBar / Body 0x4b78ed4 / getter 0x100baa964 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected274 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ComposerHostBar.2", true) ? n3(c) : n7(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .center, spacing: 0.0) {
            n4(c)
            n6(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ComposerHostBar.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview274: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerHostBar")
    }
}
#endif
