// CursorUI.CursorCheckmarkIcon / Body 0x4b187f0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected524 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview524: PreviewProvider {
    static var previews: some View {
        Projection().start("CursorCheckmarkIcon")
    }
}
#endif
