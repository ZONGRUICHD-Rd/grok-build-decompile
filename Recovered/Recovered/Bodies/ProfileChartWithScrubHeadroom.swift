// cursor_ios.ProfileChartWithScrubHeadroom / Body 0x4bac3ce / getter 0x100d76f44 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected329 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .center, spacing: 4.0) {
            n1(c)
            n5(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).fixedSize())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProfileChartScrubLabel", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview329: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileChartWithScrubHeadroom")
    }
}
#endif
