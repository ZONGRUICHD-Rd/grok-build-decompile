// cursor_ios.ProfileTokensSection / Body 0x4bad982 / getter 0x100d7f56c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected337 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n3(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ProfileStatTile", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ProfileChartWithScrubHeadroom", slots: [n4(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ProfileTokensSection.4", true) ? n5(c) : n8(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProfileTokensSection.5", true) ? n6(c) : n7(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ProfileChartKeylines", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ProfileChartEmptyState", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).frame(height: 160.0, alignment: .center))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Opaque")
    }
}

#if DEBUG
struct BodyPreview337: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileTokensSection")
    }
}
#endif
