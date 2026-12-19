// MarkdownRendering.MarkdownMediaRow / Body 0x4c6b79a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected491 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MarkdownMediaTile", slots: [])
    }
}

#if DEBUG
struct BodyPreview491: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkdownMediaRow")
    }
}
#endif
