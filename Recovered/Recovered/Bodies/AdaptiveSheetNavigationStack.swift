// CursorUI.AdaptiveSheetNavigationStack / Body 0x4c88b32 / getter 0x101b1e6c8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected583 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetPresentation", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetRootChrome", slots: [n3(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview583: PreviewProvider {
    static var previews: some View {
        Projection().start("AdaptiveSheetNavigationStack")
    }
}
#endif
