// cursor_ios.PlanReadyLabel / Body 0x4b5c99a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected237 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n1(c)
            n2(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("PlanReadyGlyph", slots: [])
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview237: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanReadyLabel")
    }
}
#endif
