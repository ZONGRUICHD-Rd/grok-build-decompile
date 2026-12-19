// cursor_ios.RepoMenuLabel / Body 0x4aff01e / getter 0x100c9e1e4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected306 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview306: PreviewProvider {
    static var previews: some View {
        Projection().start("RepoMenuLabel")
    }
}
#endif
