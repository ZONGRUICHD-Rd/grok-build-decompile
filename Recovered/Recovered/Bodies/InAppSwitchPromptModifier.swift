// cursor_ios.InAppSwitchPromptModifier / Body 0x4ad3f98 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected1 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview1: PreviewProvider {
    static var previews: some View {
        Projection().start("InAppSwitchPromptModifier")
    }
}
#endif
