// cursor_ios.ConversationStoreScenePhaseObserver / Body 0x4b07738 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected77 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview77: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationStoreScenePhaseObserver")
    }
}
#endif
