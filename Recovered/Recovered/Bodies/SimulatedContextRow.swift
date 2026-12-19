// cursor_ios.SimulatedContextRow / Body 0x4b25b5c / getter 0x1009f3600 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected146 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("SimulatedContextRow.0", true) ? n1(c) : n8(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).buttonStyle(.plain))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n4(c) }.disabled(true))
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ChatEventLine", slots: [])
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
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ChatEventLine", slots: [])
    }
}

#if DEBUG
struct BodyPreview146: PreviewProvider {
    static var previews: some View {
        Projection().start("SimulatedContextRow")
    }
}
#endif
