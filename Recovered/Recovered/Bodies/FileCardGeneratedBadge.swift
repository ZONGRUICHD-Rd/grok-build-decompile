// CursorUI.FileCardGeneratedBadge / Body 0x4b14002 / getter 0x101adcacc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected544 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.candidate("Generated", "Text")
    }
}

#if DEBUG
struct BodyPreview544: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardGeneratedBadge")
    }
}
#endif
