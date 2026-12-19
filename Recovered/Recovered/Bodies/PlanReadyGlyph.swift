// cursor_ios.PlanReadyGlyph / Body 0x4adde5e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected236 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
}

#if DEBUG
struct BodyPreview236: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanReadyGlyph")
    }
}
#endif
