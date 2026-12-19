// cursor_ios.PasteAwareTextView / Body 0x4c36dd8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected300 {
    static func n0(_ c: Projection) -> AnyView {
        c.draft.map { AnyView(PasteAwareTextView(text: $0, files: c.files)) } ?? AnyView(LocalBinding("") { PasteAwareTextView(text: $0, files: c.files) })
    }
}

#if DEBUG
struct BodyPreview300: PreviewProvider {
    static var previews: some View {
        Projection().start("PasteAwareTextView")
    }
}
#endif
