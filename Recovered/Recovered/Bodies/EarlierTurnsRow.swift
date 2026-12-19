// cursor_ios.EarlierTurnsRow / Body 0x4b258a6 / getter 0x1009f0740 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected141 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).buttonStyle(.plain))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n3(c) }.disabled(true))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
}

#if DEBUG
struct BodyPreview141: PreviewProvider {
    static var previews: some View {
        Projection().start("EarlierTurnsRow")
    }
}
#endif
