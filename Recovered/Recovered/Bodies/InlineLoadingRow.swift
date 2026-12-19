// CursorUI.InlineLoadingRow / Body 0x4c84636 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected553 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n3(c)
            n4(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview553: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineLoadingRow")
    }
}
#endif
