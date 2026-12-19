// cursor_ios.ProfileAgentsSection / Body 0x4bab858 / getter 0x100d6ef84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected328 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n5(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ProfileStatTile", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProfileStatTile", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ProfileChartWithScrubHeadroom", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ProfileAgentsSection.6", true) ? n7(c) : n10(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ProfileAgentsSection.7", true) ? n8(c) : n9(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("ProfileChartKeylines", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ProfileChartEmptyState", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).frame(height: 160.0, alignment: .center))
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
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Opaque")
    }
}

#if DEBUG
struct BodyPreview328: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileAgentsSection")
    }
}
#endif
