// cursor_ios.ConversationLoadingOverlay / Body 0x4b0756c / getter 0x1008cfc90 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected73 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ConversationLoadingInstaller", slots: [])
    }
}

#if DEBUG
struct BodyPreview73: PreviewProvider {
    static var previews: some View {
        Projection().start("ConversationLoadingOverlay")
    }
}
#endif
