// cursor_ios.TurnEndedAtLabel / Body 0x4b27324 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected148 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview148: PreviewProvider {
    static var previews: some View {
        Projection().start("TurnEndedAtLabel")
    }
}
#endif
