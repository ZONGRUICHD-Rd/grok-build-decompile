// cursor_ios.EditDiffStatsBadge / Body 0x4b27956 / getter 0x1009f6b78 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected150 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("EditDiffStatsBadge.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("EditDiffStatsBadge.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview150: PreviewProvider {
    static var previews: some View {
        Projection().start("EditDiffStatsBadge")
    }
}
#endif
