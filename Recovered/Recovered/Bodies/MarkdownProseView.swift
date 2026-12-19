// MarkdownRendering.MarkdownProseView / Body 0x4c705aa / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected497 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MarkdownProseTextViewRepresentable", slots: [])
    }
}

#if DEBUG
struct BodyPreview497: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkdownProseView")
    }
}
#endif
