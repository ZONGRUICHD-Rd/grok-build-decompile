// cursor_ios.SearchEmptyState / Body 0x4b1c280 / getter 0x10096a0a4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected125 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n1(c)
            n3(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview125: PreviewProvider {
    static var previews: some View {
        Projection().start("SearchEmptyState")
    }
}
#endif
