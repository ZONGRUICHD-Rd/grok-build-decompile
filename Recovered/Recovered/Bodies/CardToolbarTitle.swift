// CursorUI.CardToolbarTitle / Body 0x4c7d3ca / getter 0x101ab020c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected516 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).fixedSize())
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
        AnyView(HStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("CardToolbarTitle.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview516: PreviewProvider {
    static var previews: some View {
        Projection().start("CardToolbarTitle")
    }
}
#endif
