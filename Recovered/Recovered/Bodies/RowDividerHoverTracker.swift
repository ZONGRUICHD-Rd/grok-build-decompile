// CursorUI.RowDividerHoverTracker / Body 0x4c891d8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected589 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview589: PreviewProvider {
    static var previews: some View {
        Projection().start("RowDividerHoverTracker")
    }
}
#endif
