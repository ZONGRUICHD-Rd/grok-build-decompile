// cursor_ios.TeamResolutionLoadingView / Body 0x4adc1a0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected9 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n2(c)
            n4(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("TeamResolutionLoadingView.4", true) ? n5(c) : n17(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n15(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
}

#if DEBUG
struct BodyPreview9: PreviewProvider {
    static var previews: some View {
        Projection().start("TeamResolutionLoadingView")
    }
}
#endif
