// cursor_ios.ProjectInviteRow / Body 0x4b12f96 / getter 0x10091a840 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected89 {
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
        AnyView(n4(c).buttonStyle(.plain))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n5(c) }.disabled(true))
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview89: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectInviteRow")
    }
}
#endif
