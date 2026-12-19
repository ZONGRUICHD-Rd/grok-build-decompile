// cursor_ios.AgentRowSelectionBackground / Body 0x4afc422 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected51 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview51: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentRowSelectionBackground")
    }
}
#endif
