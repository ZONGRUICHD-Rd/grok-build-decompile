// SyntaxHighlightingUI.SyntaxHighlightedText / Body 0x4c79626 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected510 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview510: PreviewProvider {
    static var previews: some View {
        Projection().start("SyntaxHighlightedText")
    }
}
#endif
