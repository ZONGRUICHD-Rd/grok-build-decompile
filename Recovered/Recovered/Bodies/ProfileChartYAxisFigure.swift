// cursor_ios.ProfileChartYAxisFigure / Body 0x4bac556 / getter 0x100d750bc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected333 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n3(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProfileChartYAxisFigure.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview333: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileChartYAxisFigure")
    }
}
#endif
