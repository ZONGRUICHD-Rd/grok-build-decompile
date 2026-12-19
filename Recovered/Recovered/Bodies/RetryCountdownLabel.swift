// cursor_ios.RetryCountdownLabel / Body 0x4ade5f2 / getter 0x100b3eb90 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected254 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.candidate("Try again in ", "Text")
    }
}

#if DEBUG
struct BodyPreview254: PreviewProvider {
    static var previews: some View {
        Projection().start("RetryCountdownLabel")
    }
}
#endif
