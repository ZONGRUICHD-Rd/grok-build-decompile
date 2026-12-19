// cursor_ios.DeleteAccountRow / Body 0x4bbfbde / getter 0x100dd91c8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected352 {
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
        AnyView(n5(c).buttonStyle(.plain))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview352: PreviewProvider {
    static var previews: some View {
        Projection().start("DeleteAccountRow")
    }
}
#endif
