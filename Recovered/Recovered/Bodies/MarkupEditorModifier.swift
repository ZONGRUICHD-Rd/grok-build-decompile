// MarkupEditor.MarkupEditorModifier / Body 0x4c31fe0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected409 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview409: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkupEditorModifier")
    }
}
#endif
